create or replace type kfg.kfg_feed_entity as object (
        entity_id       varchar2(256),
        is_deleted      integer,
        trip_update     kfg_trip_update,
        vehicle         kfg_vehicle_position,
        alert           kfg_alert,
        has_trip_update integer,  -- 1/0 (PL/SQL record-ben nincs kenyelmes "is null" a nested objektumokra)
        has_vehicle     integer,
        has_alert       integer
);
/


-- sqlcl_snapshot {"hash":"bb05a733ad89cd736c3294b30c326cd935cf3ad2","type":"TYPE_SPEC","name":"KFG_FEED_ENTITY","schemaName":"KFG","sxml":""}