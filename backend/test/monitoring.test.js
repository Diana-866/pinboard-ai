"use strict";

const test = require("node:test");
const assert = require("node:assert/strict");

const {
  incrementCounter,
  setGauge,
  observeHistogram,
  getCounter,
  getGauge,
  getHistogramStats,
  formatPrometheusMetrics,
  checkThresholds,
  startMetricsCollection,
  stopMetricsCollection,
} = require("../monitoring");

test("incrementCounter increments and retrieves counters", () => {
  incrementCounter("test_counter", { label: "value" }, 5);
  assert.equal(getCounter("test_counter", { label: "value" }), 5);
  incrementCounter("test_counter", { label: "value" }, 3);
  assert.equal(getCounter("test_counter", { label: "value" }), 8);
});

test("setGauge sets and retrieves gauges", () => {
  setGauge("test_gauge", 42, { label: "value" });
  assert.equal(getGauge("test_gauge", { label: "value" }), 42);
  setGauge("test_gauge", 100, { label: "value" });
  assert.equal(getGauge("test_gauge", { label: "value" }), 100);
});

test("observeHistogram records values and computes stats", () => {
  for (let i = 1; i <= 100; i++) {
    observeHistogram("test_histogram", i, { label: "value" });
  }
  const stats = getHistogramStats("test_histogram", { label: "value" });
  assert.ok(stats);
  assert.equal(stats.count, 100);
  assert.equal(stats.min, 1);
  assert.equal(stats.max, 100);
  assert.equal(stats.avg, 50.5);
});

test("formatPrometheusMetrics outputs Prometheus format", () => {
  // Clear metrics from previous tests
  const monitoring = require("../monitoring");
  monitoring.counters.clear();
  monitoring.gauges.clear();
  monitoring.histograms.clear();

  console.log("Before adding metrics:", {
    counters: monitoring.counters.size,
    gauges: monitoring.gauges.size,
    histograms: monitoring.histograms.size,
  });

  incrementCounter("http_requests_total", { method: "GET", status: "200" }, 10);
  setGauge("process_memory_bytes", 1024);
  observeHistogram("http_request_duration_seconds", 0.1, { method: "GET" });
  observeHistogram("http_request_duration_seconds", 0.2, { method: "GET" });

  console.log("After adding metrics:", {
    counters: monitoring.counters.size,
    gauges: monitoring.gauges.size,
    histograms: monitoring.histograms.size,
  });
  console.log("Counter keys:", Array.from(monitoring.counters.keys()));
  console.log("Gauge keys:", Array.from(monitoring.gauges.keys()));
  console.log("Histogram keys:", Array.from(monitoring.histograms.keys()));

  const output = formatPrometheusMetrics();
  console.log("Output:", output);

  assert.ok(output.includes('http_requests_total{method="GET",status="200"} 10'));
  assert.ok(output.includes("process_memory_bytes{} 1024"));
  assert.ok(output.includes("http_request_duration_seconds_count"));
  assert.ok(output.includes("http_request_duration_seconds_sum"));
  assert.ok(output.includes("http_request_duration_seconds_avg"));
  assert.ok(output.includes("http_request_duration_seconds_p50"));
  assert.ok(output.includes("http_request_duration_seconds_p95"));
  assert.ok(output.includes("http_request_duration_seconds_p99"));
});

test("checkThresholds returns alerts for high error rate", () => {
  incrementCounter("http_requests_total", { status: "5xx" }, 10);
  incrementCounter("http_requests_total", { status: "200" }, 10);
  const alerts = checkThresholds();
  assert.ok(alerts.some((a) => a.name === "high_error_rate"));
});

test("checkThresholds returns alerts for high DB latency", () => {
  for (let i = 0; i < 100; i++) {
    observeHistogram("db_query_duration_seconds", 2.0);
  }
  const alerts = checkThresholds();
  assert.ok(alerts.some((a) => a.name === "high_db_latency"));
});

test("checkThresholds returns alerts for email queue backlog", () => {
  setGauge("email_outbox_pending", 150);
  const alerts = checkThresholds();
  assert.ok(alerts.some((a) => a.name === "email_queue_backlog"));
});

test("startMetricsCollection and stopMetricsCollection work", () => {
  startMetricsCollection(1000);
  stopMetricsCollection();
  startMetricsCollection(1000);
  stopMetricsCollection();
  assert.ok(true);
});

test("getHistogramStats returns null for empty histogram", () => {
  const stats = getHistogramStats("empty_histogram");
  assert.equal(stats, null);
});

test("getCounter returns 0 for missing counter", () => {
  assert.equal(getCounter("missing_counter"), 0);
});

test("getGauge returns undefined for missing gauge", () => {
  assert.equal(getGauge("missing_gauge"), undefined);
});

test("multiple labels create separate metrics", () => {
  incrementCounter("test", { a: "1" }, 1);
  incrementCounter("test", { a: "2" }, 2);
  assert.equal(getCounter("test", { a: "1" }), 1);
  assert.equal(getCounter("test", { a: "2" }), 2);
});