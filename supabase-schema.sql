-- Jhotpot Live: Supabase schema
-- Run this whole file in Supabase → SQL Editor → New query.
-- After creating your own account in Supabase Auth, replace the UUID below
-- with your account's Auth user ID and run the final INSERT/UPSERT statement.

create extension if not exists pgcrypto;

create table if not exists public.site_config (
  id integer primary key default 1 check (id = 1),
  admin_user_id uuid references auth.users(id) on delete set null
);

insert into public.site_config (id, admin_user_id)
values (1, null)
on conflict (id) do nothing;

create table if not exists public.matches (
  id uuid primary key default gen_random_uuid(),
  sport text not null,
  tournament text not null default '',
  home_team text not null,
  away_team text not null,
  status text not null default 'Upcoming'
    check (status in ('Live','Upcoming','Finished')),
  start_time text not null default '',
  score text not null default '',
  stream_url text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.site_config enable row level security;
alter table public.matches enable row level security;

drop policy if exists "Public can read site config" on public.site_config;
create policy "Public can read site config"
on public.site_config for select to anon, authenticated using (true);

drop policy if exists "Public can read matches" on public.matches;
create policy "Public can read matches"
on public.matches for select to anon, authenticated using (true);

drop policy if exists "Only configured admin can insert matches" on public.matches;
create policy "Only configured admin can insert matches"
on public.matches for insert to authenticated
with check (auth.uid() = (select admin_user_id from public.site_config where id = 1));

drop policy if exists "Only configured admin can update matches" on public.matches;
create policy "Only configured admin can update matches"
on public.matches for update to authenticated
using (auth.uid() = (select admin_user_id from public.site_config where id = 1))
with check (auth.uid() = (select admin_user_id from public.site_config where id = 1));

drop policy if exists "Only configured admin can delete matches" on public.matches;
create policy "Only configured admin can delete matches"
on public.matches for delete to authenticated
using (auth.uid() = (select admin_user_id from public.site_config where id = 1));

grant select on public.site_config to anon, authenticated;
grant select, insert, update, delete on public.matches to authenticated;
grant select on public.matches to anon;

-- Enable Realtime updates for the public match list.
do $$
begin
  alter publication supabase_realtime add table public.matches;
exception when duplicate_object then null;
when undefined_object then null;
end $$;

-- IMPORTANT: after you sign up in Supabase Authentication → Users,
-- copy YOUR user UUID and replace YOUR_AUTH_USER_UUID below.
-- Then run this statement separately:
-- update public.site_config
-- set admin_user_id = 'YOUR_AUTH_USER_UUID'
-- where id = 1;
