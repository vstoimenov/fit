-- End the test-phase keep-warm (migrations 20261027160000 and 20261027170000). Every five minutes it
-- asked for twelve routes, around 3,500 function runs a day with no visitor behind them, and that
-- alone used about a third of the account's monthly Active CPU. A cold page now costs its first
-- visitor about a second; nothing else changes. `run_warm_ping()` and `warm_cron_status()` stay, so
-- the job can come back with
--   select cron.schedule('warm-every-5-min', '*/5 * * * *', $$select public.run_warm_ping()$$);
do $$
begin
  if exists (select 1 from cron.job where jobname = 'warm-every-5-min') then
    perform cron.unschedule('warm-every-5-min');
  end if;
end $$;
