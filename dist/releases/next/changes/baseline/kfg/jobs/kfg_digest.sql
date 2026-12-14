-- liquibase formatted sql
-- changeset KFG:1797265555788 stripComments:false  logicalFilePath:baseline/kfg/jobs/kfg_digest.sql
-- sqlcl_snapshot src/database/kfg/jobs/kfg_digest.sql:null:70c359b54cca91ecc6367779ac381560c8f79f6f:create

begin
    dbms_scheduler.create_job(
        job_name            => 'KFG.KFG_DIGEST',
        job_type            => 'PLSQL_BLOCK',
        job_action          => 'BEGIN KFG_METRICS.BUILD_DIGEST; END;',
        start_date          => timestamp '2026-12-14 17:22:33.004732',
        repeat_interval     => 'freq=daily; byhour=4; byminute=45',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Kesesfigyelo: napi osszefoglalo + push',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => 'KFG.KFG_DIGEST',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => 'KFG.KFG_DIGEST',
        attribute => 'job_priority',
        value     => 3
    );

end;
/

