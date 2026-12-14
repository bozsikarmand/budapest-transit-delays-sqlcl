-- liquibase formatted sql
-- changeset KFG:1797265555772 stripComments:false  logicalFilePath:baseline/kfg/jobs/kfg_fetch_rt.sql
-- sqlcl_snapshot src/database/kfg/jobs/kfg_fetch_rt.sql:null:9516d5a520c66144ef75d9c183b827de4de9261c:create

begin
    dbms_scheduler.create_job(
        job_name            => 'KFG.KFG_FETCH_RT',
        job_type            => 'PLSQL_BLOCK',
        job_action          => 'BEGIN KFG_FETCH.RUN_RT_FETCH; END;',
        start_date          => timestamp '2026-12-14 17:22:32.707533',
        repeat_interval     => 'freq=minutely; interval=1',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Kesesfigyelo: perces GTFS-RT gyujtes (BKK, kimeletesen)',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => 'KFG.KFG_FETCH_RT',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => 'KFG.KFG_FETCH_RT',
        attribute => 'job_priority',
        value     => 3
    );

end;
/

