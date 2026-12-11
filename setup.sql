-- Likkle Bit temp log tables (run once in the Supabase SQL editor)
create table if not exists public.likklebit_temperature_logs (
  id bigint generated always as identity primary key,
  unit_id text not null, unit_name text, area text, session text,
  temperature numeric not null, corrective_action text, staff_name text,
  logged_at timestamptz not null default now(), log_date date not null
);
create table if not exists public.likklebit_probe_calibration_logs (
  id bigint generated always as identity primary key,
  probe_name text not null, ice_water_temp numeric, boiling_water_temp numeric,
  ice_pass boolean, boil_pass boolean, overall_pass boolean,
  corrective_action text, staff_name text, notes text,
  logged_at timestamptz not null default now(), log_date date not null
);
alter table public.likklebit_temperature_logs enable row level security;
alter table public.likklebit_probe_calibration_logs enable row level security;
create policy "anon read" on public.likklebit_temperature_logs for select to anon using (true);
create policy "anon insert" on public.likklebit_temperature_logs for insert to anon with check (true);
create policy "anon read" on public.likklebit_probe_calibration_logs for select to anon using (true);
create policy "anon insert" on public.likklebit_probe_calibration_logs for insert to anon with check (true);
alter publication supabase_realtime add table public.likklebit_temperature_logs;
