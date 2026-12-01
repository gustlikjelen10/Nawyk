-- Wklej całość w Supabase → SQL Editor → Run

create table if not exists public.habit_cats (
  id text primary key,
  n text not null,
  e text not null,
  t bigint not null
);

create table if not exists public.habit_events (
  id text primary key,
  cat text not null,
  k text not null check (k in ('s', 'r')),
  ts bigint not null,
  g text
);

create index if not exists habit_events_ts on public.habit_events (ts);

alter table public.habit_cats enable row level security;
alter table public.habit_events enable row level security;

-- Bez logowania: każdy, kto zna adres apki, może czytać i zmieniać dane.
create policy "open cats" on public.habit_cats
  for all to anon, authenticated using (true) with check (true);

create policy "open events" on public.habit_events
  for all to anon, authenticated using (true) with check (true);
