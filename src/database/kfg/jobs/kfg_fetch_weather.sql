begin
    dbms_scheduler.create_job(
        job_name            => 'KFG.KFG_FETCH_WEATHER',
        job_type            => 'PLSQL_BLOCK',
        job_action          => 'BEGIN KFG_FETCH.FETCH_WEATHER(3); END;',
        start_date          => timestamp '2026-12-14 17:22:32.949865',
        repeat_interval     => 'freq=hourly; interval=6',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Kesesfigyelo: idojaras frissites (open-meteo)',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => 'KFG.KFG_FETCH_WEATHER',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => 'KFG.KFG_FETCH_WEATHER',
        attribute => 'job_priority',
        value     => 3
    );

end;
/


-- sqlcl_snapshot {"hash":"889e4c8cdcc54ec37584920297f66f962c6b6bc4","type":"JOB","name":"KFG_FETCH_WEATHER","schemaName":"KFG","sxml":""}