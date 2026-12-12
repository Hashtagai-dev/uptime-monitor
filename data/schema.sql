-- uptime-monitor: PostgreSQL 16 reference schema.
CREATE EXTENSION IF NOT EXISTS citext;

CREATE OR REPLACE FUNCTION gen_uuid_v7() RETURNS uuid AS $$
  SELECT encode(set_bit(set_bit(overlay(uuid_send(gen_random_uuid()) PLACING
    substring(int8send(floor(extract(epoch FROM clock_timestamp()) * 1000)::bigint) FROM 3)
    FROM 1 FOR 6), 52, 1), 53, 1), 'hex')::uuid;
$$ LANGUAGE sql VOLATILE;

CREATE TABLE teams (id uuid PRIMARY KEY DEFAULT gen_uuid_v7(), name text NOT NULL);

CREATE TABLE monitors (
  id               uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  team_id          uuid NOT NULL REFERENCES teams(id) ON DELETE CASCADE,
  type             text NOT NULL CHECK (type IN ('http','keyword','json','tcp','ping','dns','ssl','domain','heartbeat')),
  name             text NOT NULL,
  target           text NOT NULL,                     -- URL, host:port, hostname; for heartbeat a label
  settings         jsonb NOT NULL DEFAULT '{}',       -- accepted statuses, keyword, json path, method, headers (secret values encrypted elsewhere)
  interval_s       int NOT NULL DEFAULT 60 CHECK (interval_s BETWEEN 30 AND 86400),
  timeout_ms       int NOT NULL DEFAULT 10000,
  regions          text[] NOT NULL DEFAULT '{eu,us}' CHECK (cardinality(regions) >= 1),
  policy           jsonb NOT NULL DEFAULT '{"failuresToDown":3,"successesToUp":2,"regionsToConfirm":2}',
  paused           boolean NOT NULL DEFAULT false,
  next_check_at    timestamptz NOT NULL DEFAULT now(),
  push_token_hash  char(64) UNIQUE,                   -- heartbeat monitors: /push/<token>
  created_at       timestamptz NOT NULL DEFAULT now(),
  CHECK (timeout_ms < interval_s * 1000),
  CHECK ((type = 'heartbeat') = (push_token_hash IS NOT NULL)),
  CHECK ((policy->>'regionsToConfirm')::int <= cardinality(regions))
);
CREATE INDEX monitors_due_idx ON monitors (next_check_at) WHERE NOT paused AND type <> 'heartbeat';

CREATE TABLE monitor_state (
  monitor_id             uuid PRIMARY KEY REFERENCES monitors(id) ON DELETE CASCADE,
  status                 text NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','up','down','maintenance')),
  consecutive_failures   int NOT NULL DEFAULT 0,
  consecutive_successes  int NOT NULL DEFAULT 0,
  failing_regions        text[] NOT NULL DEFAULT '{}',
  down_since             timestamptz,
  last_check_at          timestamptz,
  CHECK ((status = 'down') = (down_since IS NOT NULL))
);

-- Raw results, one partition per month; old partitions are dropped (retention) after rollups.
CREATE TABLE checks (
  monitor_id   uuid NOT NULL,
  at           timestamptz NOT NULL,
  region       text NOT NULL,
  ok           boolean NOT NULL,
  status_code  int,
  latency_ms   int,
  phases       jsonb,                                 -- { dns, connect, tls, firstByte, download }
  error        text
) PARTITION BY RANGE (at);
CREATE INDEX checks_monitor_at_idx ON checks (monitor_id, at DESC);

CREATE OR REPLACE FUNCTION ensure_checks_partition(p_month date) RETURNS void AS $$
DECLARE start date := date_trunc('month', p_month); finish date := (date_trunc('month', p_month) + interval '1 month')::date;
BEGIN
  EXECUTE format('CREATE TABLE IF NOT EXISTS %I PARTITION OF checks FOR VALUES FROM (%L) TO (%L)',
                 'checks_' || to_char(start, 'YYYY_MM'), start, finish);
END $$ LANGUAGE plpgsql;
SELECT ensure_checks_partition(current_date);
SELECT ensure_checks_partition((current_date + interval '1 month')::date);

CREATE TABLE incidents (
  id               uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  monitor_id       uuid NOT NULL REFERENCES monitors(id) ON DELETE CASCADE,
  started_at       timestamptz NOT NULL,
  acknowledged_at  timestamptz,
  acknowledged_by  uuid,
  resolved_at      timestamptz,
  first_error      text,
  cause            text,
  published        boolean NOT NULL DEFAULT false,    -- shown on status pages
  CHECK (resolved_at IS NULL OR resolved_at >= started_at)
);
CREATE UNIQUE INDEX incidents_one_open ON incidents (monitor_id) WHERE resolved_at IS NULL;

CREATE TABLE incident_updates (
  id           uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  incident_id  uuid NOT NULL REFERENCES incidents(id) ON DELETE CASCADE,
  status       text NOT NULL CHECK (status IN ('investigating','identified','monitoring','resolved')),
  message      text NOT NULL,
  created_at   timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE maintenance_windows (
  id         uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  team_id    uuid NOT NULL REFERENCES teams(id) ON DELETE CASCADE,
  title      text NOT NULL,
  starts_at  timestamptz NOT NULL,
  ends_at    timestamptz NOT NULL,
  CHECK (ends_at > starts_at)
);
CREATE TABLE maintenance_monitors (
  maintenance_id  uuid NOT NULL REFERENCES maintenance_windows(id) ON DELETE CASCADE,
  monitor_id      uuid NOT NULL REFERENCES monitors(id) ON DELETE CASCADE,
  PRIMARY KEY (maintenance_id, monitor_id)
);

CREATE OR REPLACE FUNCTION in_maintenance(p_monitor uuid, p_at timestamptz) RETURNS boolean AS $$
  SELECT EXISTS (SELECT 1 FROM maintenance_monitors mm JOIN maintenance_windows w ON w.id = mm.maintenance_id
                  WHERE mm.monitor_id = p_monitor AND p_at >= w.starts_at AND p_at < w.ends_at);
$$ LANGUAGE sql STABLE;

-- Scheduler: claim due monitors and move their next check forward (with up to 10% jitter), atomically.
CREATE OR REPLACE FUNCTION claim_due_checks(p_limit int) RETURNS TABLE (monitor_id uuid, regions text[]) AS $$
  UPDATE monitors m
     SET next_check_at = now() + make_interval(secs => m.interval_s * (1 + random() * 0.1))
   WHERE m.id IN (SELECT id FROM monitors WHERE NOT paused AND type <> 'heartbeat' AND next_check_at <= now()
                   ORDER BY next_check_at LIMIT p_limit FOR UPDATE SKIP LOCKED)
  RETURNING m.id, m.regions;
$$ LANGUAGE sql;

CREATE TABLE alert_channels (
  id        uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  team_id   uuid NOT NULL REFERENCES teams(id) ON DELETE CASCADE,
  type      text NOT NULL CHECK (type IN ('email','slack','discord','telegram','teams','sms','webhook','pagerduty')),
  name      text NOT NULL,
  config_encrypted bytea NOT NULL
);

CREATE TABLE status_pages (
  id             uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  team_id        uuid NOT NULL REFERENCES teams(id) ON DELETE CASCADE,
  slug           citext NOT NULL UNIQUE CHECK (slug ~ '^[a-z0-9-]{3,40}$'),
  title          text NOT NULL,
  custom_domain  citext UNIQUE,
  theme          jsonb NOT NULL DEFAULT '{}'
);
CREATE TABLE status_components (
  id              uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  status_page_id  uuid NOT NULL REFERENCES status_pages(id) ON DELETE CASCADE,
  name            text NOT NULL,
  position        int NOT NULL DEFAULT 0,
  manual_status   text CHECK (manual_status IN ('operational','degraded','partial_outage','major_outage'))
);
CREATE TABLE status_component_monitors (
  component_id  uuid NOT NULL REFERENCES status_components(id) ON DELETE CASCADE,
  monitor_id    uuid NOT NULL REFERENCES monitors(id) ON DELETE CASCADE,
  PRIMARY KEY (component_id, monitor_id)
);
