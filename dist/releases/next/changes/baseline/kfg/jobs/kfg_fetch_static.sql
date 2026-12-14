-- liquibase formatted sql
-- changeset KFG:1797265555755 stripComments:false  logicalFilePath:baseline/kfg/jobs/kfg_fetch_static.sql
-- sqlcl_snapshot src/database/kfg/jobs/kfg_fetch_static.sql:null:9f56ac6c51f2bb97ae1795fdd21127b605fa4bec:create

begin
    dbms_scheduler.create_job(
        job_name            => 'KFG.KFG_FETCH_STATIC',
        job_type            => 'PLSQL_BLOCK',
        job_action          => 'BEGIN KFG_FETCH.RUN_STATIC_FETCH; END;',
        start_date          => timestamp '2026-12-14 17:22:32.809325',
        repeat_interval     => 'freq=daily; byhour=3; byminute=40',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Kesesfigyelo: napi statikus GTFS frissites',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => 'KFG.KFG_FETCH_STATIC',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => 'KFG.KFG_FETCH_STATIC',
        attribute => 'job_priority',
        value     => 3
    );

end;
/

