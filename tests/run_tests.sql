-- ============================================================================
-- run_tests.sql - Minden teszt futtatasa (futtatas a repó gyokerbol)
--   sql -name local-26ai-kfg @tests/run_tests.sql
-- Hiba eseten nem-nulla exit koddal all le (CI-barat).
-- ============================================================================
set serveroutput on size unlimited
set define off
whenever sqlerror exit sql.sqlcode

-- Teszt infrastruktura (nem resze az eles telepitesnek)
@tests/kfg_test.pks
@tests/kfg_test.pkb
@tests/kfg_test_enc.pks
@tests/kfg_test_enc.pkb

-- Tesztcsomagok
@tests/test_gtfs_rt.pks
@tests/test_gtfs_rt.pkb
@tests/test_fetch_parse.pks
@tests/test_fetch_parse.pkb
@tests/test_metrics.pks
@tests/test_metrics.pkb
@tests/test_anal.pks
@tests/test_anal.pkb
@tests/test_conf.pks
@tests/test_conf.pkb
@tests/test_report.pks
@tests/test_report.pkb

-- Futtatas
-- Előző, esetleg megszakadt futások tesztmaradékainak takarítása
-- (a teszt-seed azonosítók jellegzetesek: R-%/T-%/S-%/CD-%)
begin
  delete from kfg_rt_stop_time_update where trip_id like 'T-%' or raw_id in (select raw_id from kfg_rt_raw where feed_timestamp in (1729000008, 1729000099));
  delete from kfg_rt_trip_update     where trip_id like 'T-%' or raw_id in (select raw_id from kfg_rt_raw where feed_timestamp in (1729000008, 1729000099));
  delete from kfg_rt_alert           where alert_id like 'A-%';
  delete from kfg_chosen_route       where route_id like 'R-%' or route_short_name like 'T1%';
  delete from kfg_st_calendar_dates  where service_id like 'SVC%';
  delete from kfg_st_trip            where trip_id like 'T-%';
  delete from kfg_st_stop            where stop_id like 'S-%';
  delete from kfg_agg_route_day      where route_id like 'R-%';
  delete from kfg_report_cache       where days = 99;
  delete from kfg_st_route           where route_id like 'R-%';
  update kfg_rt_raw set feed_timestamp = -raw_id where feed_timestamp in (1729000008, 1729000099, -1729000008, -1729000099);
  commit;
end;
/

exec kfg_test_gtfs_rt.run;
exec kfg_test_fetch_parse.run;
exec kfg_test_metrics.run;
exec kfg_test_anal.run;
exec kfg_test_conf.run;
exec kfg_test_report.run;
exec kfg_test.summary;

prompt MINDEN TESZT LEFUTOTT
