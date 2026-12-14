-- liquibase formatted sql
-- changeset KFG:1797265557887 stripComments:false  logicalFilePath:baseline/kfg/type_specs/kfg_stop_time_update.sql
-- sqlcl_snapshot src/database/kfg/type_specs/kfg_stop_time_update.sql:null:76240ebc5c4255cad1255678e83db5ffdbe3e333:create

create or replace type kfg.kfg_stop_time_update as object (
        stop_sequence         integer,
        stop_id               varchar2(64),
        arrival               kfg_stop_time_event,
        departure             kfg_stop_time_event,
        schedule_relationship integer,
  -- realcity kiterjesztes (gtfs-realtime-realcity.proto, mezo 1006):
  -- a menetrendi erkezesi/indulasi idopontok a feedben vannak!
        sched_arrival_time    integer,
        sched_departure_time  integer
);
/

