-- liquibase formatted sql
-- changeset KFG:1797265557872 stripComments:false  logicalFilePath:baseline/kfg/type_specs/kfg_trip_descriptor.sql
-- sqlcl_snapshot src/database/kfg/type_specs/kfg_trip_descriptor.sql:null:22fdd0a7a1dd92cf55e4adb749ad048b0c313cdb:create

create or replace type kfg.kfg_trip_descriptor as object (
        trip_id               varchar2(64),
        route_id              varchar2(64),
        direction_id          integer,
        start_date            varchar2(8),
        start_time            varchar2(8),
        schedule_relationship integer
);
/

