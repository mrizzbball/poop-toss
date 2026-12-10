-- Keep at most 10 scores per name (each name's 10 highest).
-- Run once in Supabase: SQL Editor -> New query -> paste -> Run. Safe to run again.
-- Names are matched ignoring capital letters and extra spaces, so "Dan", "dan " and "DAN" count as one player.

-- 1) From now on: after every new score, drop that name's scores beyond its top 10.
create index if not exists runs_name_idx on public.runs (lower(btrim(name)), score desc);

create or replace function public.keep_top_10_per_name()
returns trigger
language plpgsql
security definer            -- runs with the table owner's rights; the game itself still cannot delete anything
set search_path = public
as $$
begin
  delete from public.runs r
  where lower(btrim(r.name)) = lower(btrim(new.name))
    and r.id not in (
      select id from public.runs
      where lower(btrim(name)) = lower(btrim(new.name))
      order by score desc, created_at asc, id asc   -- ties: the earlier score stays
      limit 10
    );
  return null;
end;
$$;

revoke all on function public.keep_top_10_per_name() from public;

drop trigger if exists runs_keep_top_10_per_name on public.runs;
create trigger runs_keep_top_10_per_name
  after insert on public.runs
  for each row execute function public.keep_top_10_per_name();

-- 2) One-time cleanup of what is already there.
delete from public.runs
where id in (
  select id from (
    select id, row_number() over (
      partition by lower(btrim(name))
      order by score desc, created_at asc, id asc
    ) as rn
    from public.runs
  ) ranked
  where rn > 10
);
