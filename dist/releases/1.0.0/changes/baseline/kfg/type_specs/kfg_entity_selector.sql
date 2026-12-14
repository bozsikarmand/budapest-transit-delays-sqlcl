-- liquibase formatted sql
-- changeset KFG:1797265557767 stripComments:false  logicalFilePath:baseline/kfg/type_specs/kfg_entity_selector.sql
-- sqlcl_snapshot src/database/kfg/type_specs/kfg_entity_selector.sql:null:ef5d041af4ddbcff05cbe430d4de831c5fbcd7a1:create

create or replace type kfg.kfg_entity_selector as object (
        agency_id  varchar2(64),
        route_id   varchar2(64),
        route_type integer,
        trip       kfg_trip_descriptor,
        stop_id    varchar2(64)
);
/

