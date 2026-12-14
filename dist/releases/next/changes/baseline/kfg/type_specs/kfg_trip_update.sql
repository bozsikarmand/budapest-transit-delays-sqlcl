-- liquibase formatted sql
-- changeset KFG:1797265557868 stripComments:false  logicalFilePath:baseline/kfg/type_specs/kfg_trip_update.sql
-- sqlcl_snapshot src/database/kfg/type_specs/kfg_trip_update.sql:null:0ecee7e3fd4e87f3d78c6c0db25b292d4030c374:create

create or replace type kfg.kfg_trip_update as object (
        trip              kfg_trip_descriptor,
        vehicle           kfg_vehicle_descriptor,
        tu_timestamp      integer,
        delay             integer,
        stop_time_updates kfg_stop_time_update_list
);
/

