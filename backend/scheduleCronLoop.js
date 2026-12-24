"use strict";

const { runOnce } = require("./scheduleCron");
const { getWorkerConfig } = require("./scheduleWorker");
const { logError } = require("./safeLogger");

const DEFAULT_INTERVAL_MS = 60_000;
const MIN_INTERVAL_MS = 5_000;
const MAX_INTERVAL_MS = 60 * 60 * 1000;

function resolveIntervalMs(value = process.env.SCHEDULE_CRON_INTERVAL_MS) {
  if (value === undefined || value === null || value === "") return DEFAULT_INTERVAL_MS;
  const parsed = Number(value);
  if (!Number.isSafeInteger(parsed) || parsed < MIN_INTERVAL_MS || parsed > MAX_INTERVAL_MS) {
    throw new Error("SCHEDULE_CRON_INTERVAL_MS must be an integer from 5000 to 3600000.");
  }
  return parsed;
}

/**
 * Run one scheduler batch at a time. The delay starts after the previous batch completes,
 * so slow backend requests can never overlap and build up a queue of concurrent claims.
 * runOnce owns redacted provider diagnostics; this loop deliberately does not log raw errors.
 */
async function runLoop({
  config,
  intervalMs = DEFAULT_INTERVAL_MS,
  runOnceFn = runOnce,
  waitFn = (ms) => new Promise((resolve) => setTimeout(resolve, ms)),
  shouldStop = () => false,
} = {}) {
  if (!Number.isSafeInteger(intervalMs) || intervalMs < MIN_INTERVAL_MS || intervalMs > MAX_INTERVAL_MS) {
    throw new Error("Scheduler loop interval is outside the permitted range.");
  }

  while (!shouldStop()) {
    try {
      await runOnceFn({ config });
    } catch {
      // runOnce has already emitted a safe, redacted failure event.
    }
    if (!shouldStop()) await waitFn(intervalMs);
  }
}

if (require.main === module) {
  let stopping = false;
  let wakeCurrentWait = null;
  const stop = () => {
    stopping = true;
    if (wakeCurrentWait) wakeCurrentWait();
  };
  process.once("SIGTERM", stop);
  process.once("SIGINT", stop);

  const waitFn = (ms) => new Promise((resolve) => {
    let settled = false;
    const finish = () => {
      if (settled) return;
      settled = true;
      clearTimeout(timer);
      wakeCurrentWait = null;
      resolve();
    };
    const timer = setTimeout(finish, ms);
    wakeCurrentWait = finish;
  });

  try {
    const config = getWorkerConfig();
    const intervalMs = resolveIntervalMs();
    runLoop({ config, intervalMs, shouldStop: () => stopping, waitFn }).catch(() => {
      logError("schedule_cron.loop_start_failed");
      process.exitCode = 1;
    });
  } catch {
    logError("schedule_cron.loop_start_failed");
    process.exitCode = 1;
  }
}

module.exports = { DEFAULT_INTERVAL_MS, MIN_INTERVAL_MS, MAX_INTERVAL_MS, resolveIntervalMs, runLoop };
