-- liquibase formatted sql
-- changeset KFG:1797265557276 stripComments:false  logicalFilePath:baseline/kfg/jobs/kfg_parse_rt.sql
-- sqlcl_snapshot src/database/kfg/jobs/kfg_parse_rt.sql:null:79d9d3f3e2b408cfe865d27730e502c657394f2a:create

begin
    dbms_scheduler.create_job(
        job_name            => 'KFG.KFG_PARSE_RT',
        job_type            => 'PLSQL_BLOCK',
        job_action          => 'BEGIN KFG_FETCH.RUN_PARSE; END;',
        start_date          => timestamp '2026-12-14 17:22:32.77946',
        repeat_interval     => 'freq=minutely; interval=1; bysecond=30',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Kesesfigyelo: nyers -> feldolgozott parse',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => 'KFG.KFG_PARSE_RT',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => 'KFG.KFG_PARSE_RT',
        attribute => 'job_priority',
        value     => 3
    );

end;
/

