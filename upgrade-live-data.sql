-- Jhotpot Live: add shared cache for automatic football data
-- Run once in Supabase SQL Editor.
create table if not exists public.provider_cache (
  cache_key text primary key,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.provider_cache enable row level security;
drop policy if exists "Public can read provider cache" on public.provider_cache;
create policy "Public can read provider cache" on public.provider_cache
  for select to anon, authenticated using (true);
grant select on public.provider_cache to anon, authenticated;
-- No client write policy: only the Edge Function service role updates cache.
