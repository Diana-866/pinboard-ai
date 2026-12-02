export const CALENDAR_SCHEDULE_POLL_INTERVAL_MS = 30_000;

export interface CalendarSchedulePollingOptions {
  enabled: boolean;
  isVisible: () => boolean;
  refresh: () => void;
  setIntervalFn: (callback: () => void, intervalMs: number) => number;
  clearIntervalFn: (intervalId: number) => void;
}

/**
 * Keeps persisted schedule state fresh while the signed-in customer views the calendar.
 * The first refresh is intentional: starting a 30-second interval alone leaves stale
 * worker results visible when the customer navigates back to the calendar.
 */
export function startCalendarSchedulePolling({
  enabled,
  isVisible,
  refresh,
  setIntervalFn,
  clearIntervalFn,
}: CalendarSchedulePollingOptions): () => void {
  if (!enabled) return () => {};

  const refreshWhenVisible = () => {
    if (isVisible()) refresh();
  };

  refreshWhenVisible();
  const intervalId = setIntervalFn(refreshWhenVisible, CALENDAR_SCHEDULE_POLL_INTERVAL_MS);
  return () => clearIntervalFn(intervalId);
}
