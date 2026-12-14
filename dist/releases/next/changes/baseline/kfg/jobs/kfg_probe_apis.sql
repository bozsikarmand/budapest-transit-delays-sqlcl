-- liquibase formatted sql
-- changeset KFG:1797265557264 stripComments:false  logicalFilePath:baseline/kfg/jobs/kfg_probe_apis.sql
-- sqlcl_snapshot src/database/kfg/jobs/kfg_probe_apis.sql:null:b93c010c2661a56430cbb47c5729d29462dfcabd:create

begin
    dbms_scheduler.create_job(
        job_name            => 'KFG.KFG_PROBE_APIS',
        job_type            => 'PLSQL_BLOCK',
        job_action          => 'BEGIN KFG_FETCH.PROBE_APIS; END;',
        start_date          => timestamp '2026-12-14 17:22:32.978442',
        repeat_interval     => 'freq=minutely; interval=15',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Kesesfigyelo: kulso API-k egeszsegugyi probenak',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => 'KFG.KFG_PROBE_APIS',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => 'KFG.KFG_PROBE_APIS',
        attribute => 'job_priority',
        value     => 3
    );

end;
/

