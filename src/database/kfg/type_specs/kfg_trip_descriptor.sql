create or replace type kfg.kfg_trip_descriptor as object (
        trip_id               varchar2(64),
        route_id              varchar2(64),
        direction_id          integer,
        start_date            varchar2(8),
        start_time            varchar2(8),
        schedule_relationship integer
);
/


-- sqlcl_snapshot {"hash":"22fdd0a7a1dd92cf55e4adb749ad048b0c313cdb","type":"TYPE_SPEC","name":"KFG_TRIP_DESCRIPTOR","schemaName":"KFG","sxml":""}