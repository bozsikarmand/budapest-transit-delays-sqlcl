begin
    dbms_scheduler.create_job(
        job_name            => 'KFG.KFG_BUILD_METRICS',
        job_type            => 'PLSQL_BLOCK',
        job_action          => 'BEGIN KFG_METRICS.BUILD_ALL; END;',
        start_date          => timestamp '2026-12-14 17:22:32.83795',
        repeat_interval     => 'freq=hourly; byminute=7',
        end_date            => null,
        job_class           => 'DEFAULT_JOB_CLASS',
        comments            => 'Kesesfigyelo: orankenti aggregalt mutatok (inkrementalis)',
        auto_drop           => false,
        number_of_arguments => 0
    );

    dbms_scheduler.set_attribute(
        name      => 'KFG.KFG_BUILD_METRICS',
        attribute => 'logging_level',
        value     => dbms_scheduler.logging_off
    );

    dbms_scheduler.set_attribute(
        name      => 'KFG.KFG_BUILD_METRICS',
        attribute => 'job_priority',
        value     => 3
    );

end;
/


-- sqlcl_snapshot {"hash":"49feea5173cbf7fb5d810d8cba6959dd0449fc10","type":"JOB","name":"KFG_BUILD_METRICS","schemaName":"KFG","sxml":""}