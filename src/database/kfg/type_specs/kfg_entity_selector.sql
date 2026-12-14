create or replace type kfg.kfg_entity_selector as object (
        agency_id  varchar2(64),
        route_id   varchar2(64),
        route_type integer,
        trip       kfg_trip_descriptor,
        stop_id    varchar2(64)
);
/


-- sqlcl_snapshot {"hash":"ef5d041af4ddbcff05cbe430d4de831c5fbcd7a1","type":"TYPE_SPEC","name":"KFG_ENTITY_SELECTOR","schemaName":"KFG","sxml":""}