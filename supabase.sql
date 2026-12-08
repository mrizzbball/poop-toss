-- Run this once in Supabase: SQL Editor -> New query -> paste -> Run.
-- Anyone can read the board and add a score; nobody can edit or delete scores from the game.
create table if not exists public.runs (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) between 1 and 16),
  score integer not null check (score between 1 and 5000000),
  level integer not null check (level between 1 and 1000),
  created_at timestamptz not null default now()
);
create index if not exists runs_score_idx on public.runs (score desc);
alter table public.runs enable row level security;
drop policy if exists "anyone can read scores" on public.runs;
create policy "anyone can read scores" on public.runs for select to anon using (true);
drop policy if exists "anyone can add a score" on public.runs;
create policy "anyone can add a score" on public.runs for insert to anon with check (true);
grant select, insert on public.runs to anon;
