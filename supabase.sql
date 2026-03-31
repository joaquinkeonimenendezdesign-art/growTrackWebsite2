create table if not exists public.app_state (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.app_state enable row level security;

create policy "public can read app_state"
on public.app_state
for select
to authenticated
using (true);

create policy "public can insert app_state"
on public.app_state
for insert
to authenticated
with check (true);

create policy "public can update app_state"
on public.app_state
for update
to authenticated
using (true)
with check (true);

insert into public.app_state (id, data)
values (
  'main',
  '{"config":{},"logs":[],"tasks":[],"flipDates":{},"ecRange":{"min":4,"max":6}}'::jsonb
)
on conflict (id) do nothing;
