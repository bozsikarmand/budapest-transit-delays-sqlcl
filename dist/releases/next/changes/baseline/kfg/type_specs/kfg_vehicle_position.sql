-- liquibase formatted sql
-- changeset KFG:1797265557856 stripComments:false  logicalFilePath:baseline/kfg/type_specs/kfg_vehicle_position.sql
-- sqlcl_snapshot src/database/kfg/type_specs/kfg_vehicle_position.sql:null:620c937fcf6659a28403a47a56599ec07863e8b3:create

create or replace type kfg.kfg_vehicle_position as object (
        trip                  kfg_trip_descriptor,
        vehicle               kfg_vehicle_descriptor,
        position              kfg_position,
        current_stop_sequence integer,
        stop_id               varchar2(64),
        current_status        integer,
        vp_timestamp          integer,
        congestion_level      integer,
        occupancy_status      integer
);
/

