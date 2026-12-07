-- Run this in Supabase Dashboard → SQL Editor.
create table if not exists public.zonk_games (
  id text primary key,
  state jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.zonk_games enable row level security;

-- Prototype shared-table policy: signed-in users can read and update shared game state.
create policy "signed-in users can read Zonk games"
  on public.zonk_games for select to authenticated using (true);
create policy "signed-in users can create Zonk games"
  on public.zonk_games for insert to authenticated with check (true);
create policy "signed-in users can update Zonk games"
  on public.zonk_games for update to authenticated using (true) with check (true);
