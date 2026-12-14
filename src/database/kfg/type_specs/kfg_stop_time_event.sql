create or replace type kfg.kfg_stop_time_event as object (
        delay       integer,
        event_time  integer,
        uncertainty integer
);
/


-- sqlcl_snapshot {"hash":"edffc21528be18e986f542aa1f44a6359e0dc235","type":"TYPE_SPEC","name":"KFG_STOP_TIME_EVENT","schemaName":"KFG","sxml":""}