// Reference: the uptime percentage shown on status pages. It is computed from incidents (down intervals),
// not by counting checks, so a 5-minute check interval doesn't round a 30-second outage up to 5 minutes.
// Planned maintenance is excluded from the period, so it neither counts as downtime nor as uptime.
export interface Interval { start: number; end: number }

/** Merge overlapping intervals and clip them to [from, to]. */
export function normalize(intervals: Interval[], from: number, to: number): Interval[] {
  const clipped = intervals
    .map((interval) => ({ start: Math.max(interval.start, from), end: Math.min(interval.end, to) }))
    .filter((interval) => interval.end > interval.start)
    .sort((a, b) => a.start - b.start);
  const merged: Interval[] = [];
  for (const interval of clipped) {
    const last = merged.at(-1);
    if (last && interval.start <= last.end) last.end = Math.max(last.end, interval.end);
    else merged.push({ ...interval });
  }
  return merged;
}

const total = (intervals: Interval[]) => intervals.reduce((sum, interval) => sum + (interval.end - interval.start), 0);

/** Subtract `holes` from `intervals` (both normalized). */
function subtract(intervals: Interval[], holes: Interval[]): Interval[] {
  const result: Interval[] = [];
  for (const interval of intervals) {
    let pieces = [interval];
    for (const hole of holes) {
      pieces = pieces.flatMap((piece) => {
        if (hole.end <= piece.start || hole.start >= piece.end) return [piece];
        const parts: Interval[] = [];
        if (hole.start > piece.start) parts.push({ start: piece.start, end: hole.start });
        if (hole.end < piece.end) parts.push({ start: hole.end, end: piece.end });
        return parts;
      });
    }
    result.push(...pieces);
  }
  return result;
}

export function uptimePercent(downtime: Interval[], maintenance: Interval[], from: number, to: number): { percent: number; downMs: number; countedMs: number } {
  const maintenanceWindows = normalize(maintenance, from, to);
  const down = subtract(normalize(downtime, from, to), maintenanceWindows);
  const countedMs = to - from - total(maintenanceWindows);
  const downMs = total(down);
  const percent = countedMs <= 0 ? 100 : Math.floor(((countedMs - downMs) / countedMs) * 100_000) / 1000; // floor: never round 99.9996 up to 100
  return { percent, downMs, countedMs };
}

/** Days in the status bar: one entry per day with its uptime, for the 90-day bars. */
export function dailyBars(downtime: Interval[], maintenance: Interval[], days: number, endOfToday: number): Array<{ dayStart: number; percent: number }> {
  const DAY = 86_400_000;
  return Array.from({ length: days }, (_, i) => {
    const dayStart = endOfToday - (days - i) * DAY;
    return { dayStart, percent: uptimePercent(downtime, maintenance, dayStart, dayStart + DAY).percent };
  });
}
