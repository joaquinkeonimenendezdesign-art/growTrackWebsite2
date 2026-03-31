drop policy if exists "public can read app_state" on public.app_state;
drop policy if exists "public can insert app_state" on public.app_state;
drop policy if exists "public can update app_state" on public.app_state;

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
