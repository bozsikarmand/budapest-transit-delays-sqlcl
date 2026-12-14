-- liquibase formatted sql
-- changeset KFG:1797265557252 stripComments:false  logicalFilePath:baseline/kfg/jobs/kfg_watchdog.sql
-- sqlcl_snapshot src/database/kfg/jobs/kfg_watchdog.sql:null:854b3c78365834f63e15c78beef056a573b3ba1c:create

begin
    dbms_scheduler.create_job(
        job_name            => 'KFG.KFG_WATCHDOG',
        job_type            => 'PLSQL_BLOCK',
        job_action          => 'DECLARE
  L_UTOLSO TIMESTAMP;
BEGIN
  SELECT MAX(FETCHED_AT) INTO L_UTOLSO
  FROM KFG_RT_RAW
  WHERE FEED_TYPE IN (''TRIP_UPDATES'',''VEHICLE_POSITIONS'') AND HTTP_STATUS = 200;
  IF L_UTOLSO IS NULL OR L_UTOLSO < SYS_EXTRACT_UTC(SYSTIMESTAMP) - INTERVAL ''3'' MINUTE THEN
    KFG_FETCH.RUN_RT_FETCH;
  END IF;
END;',
        start_date          => timestamp '2026-12-14 17:22:32.919244',
        repeat_interval     => 'freq=minutely; interval=3',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Kesesfigyelo: oraado - fetch-mentes idoszak eseten ujrainditas',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => 'KFG.KFG_WATCHDOG',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => 'KFG.KFG_WATCHDOG',
        attribute => 'job_priority',
        value     => 3
    );

end;
/

