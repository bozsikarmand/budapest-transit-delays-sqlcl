-- liquibase formatted sql
-- changeset KFG:1797265557860 stripComments:false  logicalFilePath:baseline/kfg/type_specs/kfg_vehicle_descriptor.sql
-- sqlcl_snapshot src/database/kfg/type_specs/kfg_vehicle_descriptor.sql:null:f50e5c1ec609eee8d4c328d3a6ce551d370031bb:create

create or replace type kfg.kfg_vehicle_descriptor as object (
        vehicle_id    varchar2(256),
        label         varchar2(128),
        license_plate varchar2(32)
);
/

