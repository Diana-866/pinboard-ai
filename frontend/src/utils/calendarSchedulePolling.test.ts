import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import path from 'node:path';
import {
  CALENDAR_SCHEDULE_POLL_INTERVAL_MS,
  startCalendarSchedulePolling,
} from './calendarSchedulePolling';

test('entering the calendar refreshes immediately and starts a visible-only poll', () => {
  let visible = true;
  let refreshes = 0;
  let intervalCallback = () => {};
  let intervalRegistered = false;
  let clearedInterval: number | null = null;

  const stop = startCalendarSchedulePolling({
    enabled: true,
    isVisible: () => visible,
    refresh: () => { refreshes += 1; },
    setIntervalFn: (callback, intervalMs) => {
      assert.equal(intervalMs, CALENDAR_SCHEDULE_POLL_INTERVAL_MS);
      intervalRegistered = true;
      intervalCallback = callback;
      return 41;
    },
    clearIntervalFn: (intervalId) => { clearedInterval = intervalId; },
  });

  assert.equal(refreshes, 1, 'opening the calendar must request the latest persisted rows immediately');
  assert.equal(intervalRegistered, true, 'the polling interval must be registered');

  visible = false;
  intervalCallback();
  assert.equal(refreshes, 1, 'background tabs must not poll');

  visible = true;
  intervalCallback();
  assert.equal(refreshes, 2, 'a foreground interval tick must refresh the schedule');

  stop();
  assert.equal(clearedInterval, 41, 'leaving the calendar must clear its interval');
});

test('a hidden calendar does not refresh until a foreground event or tick', () => {
  let visible = false;
  let refreshes = 0;
  let intervalCallback = () => {};
  let intervalRegistered = false;

  const stop = startCalendarSchedulePolling({
    enabled: true,
    isVisible: () => visible,
    refresh: () => { refreshes += 1; },
    setIntervalFn: (callback) => {
      intervalRegistered = true;
      intervalCallback = callback;
      return 42;
    },
    clearIntervalFn: () => {},
  });

  assert.equal(refreshes, 0);
  assert.equal(intervalRegistered, true, 'the polling interval must be registered');
  intervalCallback();
  assert.equal(refreshes, 0);

  visible = true;
  intervalCallback();
  assert.equal(refreshes, 1);
  stop();
});

test('polling stays disabled without an authenticated calendar view', () => {
  let refreshes = 0;
  let schedules = 0;
  const stop = startCalendarSchedulePolling({
    enabled: false,
    isVisible: () => true,
    refresh: () => { refreshes += 1; },
    setIntervalFn: () => {
      schedules += 1;
      return 43;
    },
    clearIntervalFn: () => {},
  });

  stop();
  assert.equal(refreshes, 0);
  assert.equal(schedules, 0);
});

test('App connects calendar entry, visibility and cleanup to the polling helper', () => {
  const src = path.dirname(path.dirname(fileURLToPath(import.meta.url)));
  const app = readFileSync(path.join(src, 'App.tsx'), 'utf8');
  assert.match(app, /startCalendarSchedulePolling\(\{/);
  assert.match(app, /enabled:\s*Boolean\(user\?\.id && activeTab === 'calendar'\)/);
  assert.match(app, /isVisible:\s*\(\)\s*=> document\.visibilityState === 'visible'/);
  assert.match(app, /refresh:\s*\(\)\s*=> setScheduleReloadToken\(\(value\) => value \+ 1\)/);
  assert.match(app, /setIntervalFn:\s*\(callback, delayMs\) => window\.setInterval\(callback, delayMs\)/);
  assert.match(app, /clearIntervalFn:\s*\(intervalId\) => window\.clearInterval\(intervalId\)/);
});
