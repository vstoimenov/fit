-- The unschedule in 20261208100000 did not stop the keep-warm on the live project: its
-- 'warm-every-5-min' job belongs to another database role, so cron.job hides it from `postgres`
-- and cron.unschedule() answers "could not find valid entry". The site still got the twelve
-- requests every five minutes. Emptying the function the job calls stops them whoever owns the
-- job; the job itself then does nothing every five minutes inside the database, at no Vercel cost.
-- Grants are kept by `create or replace`. To bring the pings back, re-run the function body from
-- 20261027170000_warm_member_routes.sql and schedule the job again.
create or replace function public.run_warm_ping() returns void
language plpgsql security definer set search_path = '' as $$
begin
  return;
end $$;
