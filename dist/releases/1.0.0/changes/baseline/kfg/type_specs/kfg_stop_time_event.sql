-- liquibase formatted sql
-- changeset KFG:1797265557723 stripComments:false  logicalFilePath:baseline/kfg/type_specs/kfg_stop_time_event.sql
-- sqlcl_snapshot src/database/kfg/type_specs/kfg_stop_time_event.sql:null:edffc21528be18e986f542aa1f44a6359e0dc235:create

create or replace type kfg.kfg_stop_time_event as object (
        delay       integer,
        event_time  integer,
        uncertainty integer
);
/

