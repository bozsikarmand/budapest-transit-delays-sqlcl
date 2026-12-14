begin
    dbms_scheduler.create_job(
        job_name            => 'KFG.KFG_BUILD_FULL',
        job_type            => 'PLSQL_BLOCK',
        job_action          => 'BEGIN KFG_METRICS.BUILD_ALL(P_FULL => TRUE); END;',
        start_date          => timestamp '2026-12-14 18:22:32.879871',
        repeat_interval     => 'freq=daily; byhour=3; byminute=30',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Kesesfigyelo: ejszakai teljes napi aggregacio-ujraepites',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => 'KFG.KFG_BUILD_FULL',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => 'KFG.KFG_BUILD_FULL',
        attribute => 'job_priority',
        value     => 3
    );

end;
/


-- sqlcl_snapshot {"hash":"48945716b9f97ea4532a5e0e67f128fc92c4a29f","type":"JOB","name":"KFG_BUILD_FULL","schemaName":"KFG","sxml":""}