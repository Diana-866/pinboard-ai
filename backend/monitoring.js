"use strict";

const { logError, logInfo } = require("./safeLogger");

let supabase = null;
let fetchAllPages = null;

function getSupabase() {
  if (!supabase) {
    supabase = require("./supabase");
  }
  return supabase;
}

function getFetchAllPages() {
  if (!fetchAllPages) {
    fetchAllPages = require("./fetchAllPages").fetchAllPages;
  }
  return fetchAllPages;
}

function isTestMode() {
  return process.env.NODE_ENV === "test";
}

const METRICS_WINDOW_MS = 5 * 60 * 1000;
const ALERT_WEBHOOK_URL = process.env.ALERT_WEBHOOK_URL;

const counters = new Map();
const gauges = new Map();
const histograms = new Map();

function incrementCounter(name, labels = {}, value = 1) {
  const key = `${name}:${JSON.stringify(labels)}`;
  counters.set(key, (counters.get(key) || 0) + value);
}

function setGauge(name, value, labels = {}) {
  const key = `${name}:${JSON.stringify(labels)}`;
  gauges.set(key, value);
}

function observeHistogram(name, value, labels = {}) {
  const key = `${name}:${JSON.stringify(labels)}`;
  if (!histograms.has(key)) {
    histograms.set(key, []);
  }
  const values = histograms.get(key);
  values.push({ value, timestamp: Date.now() });
  const cutoff = Date.now() - METRICS_WINDOW_MS;
  while (values.length > 0 && values[0].timestamp < cutoff) {
    values.shift();
  }
}

function getCounter(name, labels = {}) {
  const key = `${name}:${JSON.stringify(labels)}`;
  return counters.get(key) || 0;
}

function getGauge(name, labels = {}) {
  const key = `${name}:${JSON.stringify(labels)}`;
  return gauges.get(key);
}

function getHistogramStats(name, labels = {}) {
  const key = `${name}:${JSON.stringify(labels)}`;
  const values = histograms.get(key) || [];
  if (values.length === 0) return null;
  const sorted = [...values].sort((a, b) => a.value - b.value);
  const sum = sorted.reduce((acc, v) => acc + v.value, 0);
  return {
    count: sorted.length,
    sum,
    min: sorted[0].value,
    max: sorted[sorted.length - 1].value,
    avg: sum / sorted.length,
    p50: sorted[Math.floor(sorted.length * 0.5)].value,
    p95: sorted[Math.floor(sorted.length * 0.95)].value,
    p99: sorted[Math.floor(sorted.length * 0.99)].value,
  };
}

async function sendAlert(alert) {
  if (!ALERT_WEBHOOK_URL) return;

  try {
    const response = await fetch(ALERT_WEBHOOK_URL, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        timestamp: new Date().toISOString(),
        ...alert,
      }),
    });
    if (!response.ok) {
      logError("monitoring.alert_failed", { status: response.status });
    }
  } catch (e) {
    logError("monitoring.alert_error", e);
  }
}

function checkThresholds() {
  const alerts = [];

  const errorRate = getCounter("http_requests_total", { status: "5xx" }) /
    Math.max(1, getCounter("http_requests_total"));
  if (errorRate > 0.05) {
    alerts.push({
      severity: "critical",
      name: "high_error_rate",
      message: `Error rate is ${(errorRate * 100).toFixed(1)}%`,
      value: errorRate,
    });
  }

  const dbLatency = getHistogramStats("db_query_duration_seconds");
  if (dbLatency && dbLatency.p95 > 1.0) {
    alerts.push({
      severity: "warning",
      name: "high_db_latency",
      message: `Database p95 latency is ${dbLatency.p95.toFixed(2)}s`,
      value: dbLatency.p95,
    });
  }

  const queueDepth = getGauge("email_outbox_pending");
  if (queueDepth && queueDepth > 100) {
    alerts.push({
      severity: "warning",
      name: "email_queue_backlog",
      message: `Email outbox has ${queueDepth} pending messages`,
      value: queueDepth,
    });
  }

  for (const alert of alerts) {
    sendAlert(alert);
  }

  return alerts;
}

async function collectSystemMetrics() {
  const mem = process.memoryUsage();
  setGauge("process_memory_rss_bytes", mem.rss);
  setGauge("process_memory_heap_used_bytes", mem.heapUsed);
  setGauge("process_memory_heap_total_bytes", mem.heapTotal);
  setGauge("process_uptime_seconds", process.uptime());

  if (!isTestMode()) {
    try {
      const sb = getSupabase();
      const { data: users, error } = await sb
        .from("users")
        .select("id", { count: "exact", head: true });
      if (!error) {
        setGauge("total_users", users);
      }
    } catch (e) {
      logError("monitoring.users_count_failed", e);
    }

    try {
      const sb = getSupabase();
      const { data: pending, error } = await sb
        .from("email_outbox")
        .select("id", { count: "exact", head: true })
        .eq("status", "pending");
      if (!error) {
        setGauge("email_outbox_pending", pending);
      }
    } catch (e) {
      logError("monitoring.email_queue_failed", e);
    }

    try {
      const sb = getSupabase();
      const { data: failed, error } = await sb
        .from("pin_schedules")
        .select("id", { count: "exact", head: true })
        .eq("status", "failed");
      if (!error) {
        setGauge("failed_schedules", failed);
      }
    } catch (e) {
      logError("monitoring.failed_schedules_failed", e);
    }
  }

  checkThresholds();
}

function formatPrometheusMetrics() {
  const lines = [];

  for (const [key, value] of counters) {
    try {
      const colonIndex = key.indexOf(":");
      const name = key.substring(0, colonIndex);
      const labelsStr = key.substring(colonIndex + 1);
      const labels = JSON.parse(labelsStr);
      const labelStr = Object.entries(labels)
        .map(([k, v]) => `${k}="${v}"`)
        .join(",");
      lines.push(`${name}{${labelStr}} ${value}`);
    } catch (e) {
      logError("monitoring.format_counter_failed", { key, error: e.message, stack: e.stack });
    }
  }

  for (const [key, value] of gauges) {
    try {
      const colonIndex = key.indexOf(":");
      const name = key.substring(0, colonIndex);
      const labelsStr = key.substring(colonIndex + 1);
      const labels = JSON.parse(labelsStr);
      const labelStr = Object.entries(labels)
        .map(([k, v]) => `${k}="${v}"`)
        .join(",");
      lines.push(`${name}{${labelStr}} ${value}`);
    } catch (e) {
      logError("monitoring.format_gauge_failed", { key, error: e.message, stack: e.stack });
    }
  }

  for (const [key, values] of histograms) {
    try {
      const colonIndex = key.indexOf(":");
      const name = key.substring(0, colonIndex);
      const labelsStr = key.substring(colonIndex + 1);
      const labels = JSON.parse(labelsStr);
      const labelStr = Object.entries(labels)
        .map(([k, v]) => `${k}="${v}"`)
        .join(",");
      const stats = getHistogramStats(name, labels);
      if (stats) {
        lines.push(`${name}_count{${labelStr}} ${stats.count}`);
        lines.push(`${name}_sum{${labelStr}} ${stats.sum}`);
        lines.push(`${name}_min{${labelStr}} ${stats.min}`);
        lines.push(`${name}_max{${labelStr}} ${stats.max}`);
        lines.push(`${name}_avg{${labelStr}} ${stats.avg}`);
        lines.push(`${name}_p50{${labelStr}} ${stats.p50}`);
        lines.push(`${name}_p95{${labelStr}} ${stats.p95}`);
        lines.push(`${name}_p99{${labelStr}} ${stats.p99}`);
      }
    } catch (e) {
      logError("monitoring.format_histogram_failed", { key, error: e.message, stack: e.stack });
    }
  }

  return lines.join("\n") + "\n";
}

let metricsInterval = null;

function startMetricsCollection(intervalMs = 60000) {
  if (metricsInterval) return;
  collectSystemMetrics();
  metricsInterval = setInterval(collectSystemMetrics, intervalMs);
  if (typeof metricsInterval.unref === "function") {
    metricsInterval.unref();
  }
}

function stopMetricsCollection() {
  if (metricsInterval) {
    clearInterval(metricsInterval);
    metricsInterval = null;
  }
}

module.exports = {
  incrementCounter,
  setGauge,
  observeHistogram,
  getCounter,
  getGauge,
  getHistogramStats,
  formatPrometheusMetrics,
  collectSystemMetrics,
  checkThresholds,
  sendAlert,
  startMetricsCollection,
  stopMetricsCollection,
  // Internal maps for testing
  counters,
  gauges,
  histograms,
};