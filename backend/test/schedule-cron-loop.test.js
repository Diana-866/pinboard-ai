"use strict";

const test = require("node:test");
const assert = require("node:assert/strict");
const {
  DEFAULT_INTERVAL_MS,
  MIN_INTERVAL_MS,
  MAX_INTERVAL_MS,
  resolveIntervalMs,
  runLoop,
} = require("../scheduleCronLoop");

test("VPS scheduler loop defaults to one minute and validates explicit intervals", () => {
  assert.equal(DEFAULT_INTERVAL_MS, 60_000);
  assert.equal(resolveIntervalMs(undefined), 60_000);
  assert.equal(resolveIntervalMs("15000"), 15_000);
  assert.equal(resolveIntervalMs(String(MIN_INTERVAL_MS)), MIN_INTERVAL_MS);
  assert.equal(resolveIntervalMs(String(MAX_INTERVAL_MS)), MAX_INTERVAL_MS);
  for (const invalid of ["0", "4999", "3600001", "1.5", "NaN", "1e9"]) {
    assert.throws(() => resolveIntervalMs(invalid), /SCHEDULE_CRON_INTERVAL_MS/);
  }
});

test("periodic scheduler awaits each batch, continues after failure and stops cleanly", async () => {
  const calls = [];
  const waits = [];
  let active = 0;
  let maxActive = 0;
  let stop = false;

  await runLoop({
    config: { endpoint: "https://api.example.com/internal/pinterest/schedule/run", secret: "test-secret" },
    intervalMs: 15_000,
    runOnceFn: async ({ config }) => {
      active += 1;
      maxActive = Math.max(maxActive, active);
      calls.push(config.secret);
      await Promise.resolve();
      active -= 1;
      if (calls.length === 2) throw new Error("synthetic transient failure");
      if (calls.length === 3) stop = true;
    },
    waitFn: async (ms) => { waits.push(ms); },
    shouldStop: () => stop,
  });

  assert.deepEqual(calls, ["test-secret", "test-secret", "test-secret"]);
  assert.deepEqual(waits, [15_000, 15_000]);
  assert.equal(maxActive, 1, "batches must never overlap");
});
