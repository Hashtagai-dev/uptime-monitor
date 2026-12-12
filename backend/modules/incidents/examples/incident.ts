// Reference: deciding when a monitor is DOWN. One failed check is often a blip (a dropped packet, a
// deploy), so a monitor goes down only after N consecutive failures, confirmed from a second region,
// and comes back up after M consecutive successes. Alerts fire on transitions, never on every check.
export type MonitorStatus = 'up' | 'down' | 'pending' | 'maintenance';

export interface CheckResult { ok: boolean; region: string; at: number; latencyMs?: number; error?: string }

export interface MonitorState {
  status: MonitorStatus;
  consecutiveFailures: number;
  consecutiveSuccesses: number;
  failingRegions: Set<string>;
  downSince: number | null;
}

export interface Policy { failuresToDown: number; successesToUp: number; regionsToConfirm: number }

export type Transition = { type: 'went_down'; at: number; error?: string } | { type: 'recovered'; at: number; downForMs: number } | null;

export const initialState = (): MonitorState => ({ status: 'pending', consecutiveFailures: 0, consecutiveSuccesses: 0, failingRegions: new Set(), downSince: null });

export function applyCheck(state: MonitorState, check: CheckResult, policy: Policy, inMaintenance: boolean): { state: MonitorState; transition: Transition } {
  if (inMaintenance) {
    // Checks still run (for the history) but never change the status or alert.
    return { state: { ...state, status: 'maintenance' }, transition: null };
  }
  const previous = state.status === 'maintenance' ? 'pending' : state.status;

  if (check.ok) {
    const consecutiveSuccesses = state.consecutiveSuccesses + 1;
    const next: MonitorState = { ...state, consecutiveSuccesses, consecutiveFailures: 0, failingRegions: new Set() };
    if (previous === 'down' && consecutiveSuccesses >= policy.successesToUp) {
      return { state: { ...next, status: 'up', downSince: null }, transition: { type: 'recovered', at: check.at, downForMs: check.at - (state.downSince ?? check.at) } };
    }
    return { state: { ...next, status: previous === 'down' ? 'down' : 'up' }, transition: null };
  }

  const consecutiveFailures = state.consecutiveFailures + 1;
  const failingRegions = new Set(state.failingRegions).add(check.region);
  const next: MonitorState = { ...state, consecutiveFailures, consecutiveSuccesses: 0, failingRegions };
  const confirmed = consecutiveFailures >= policy.failuresToDown && failingRegions.size >= policy.regionsToConfirm;
  if (previous !== 'down' && confirmed) {
    return { state: { ...next, status: 'down', downSince: check.at }, transition: { type: 'went_down', at: check.at, error: check.error } };
  }
  return { state: { ...next, status: previous }, transition: null };
}
