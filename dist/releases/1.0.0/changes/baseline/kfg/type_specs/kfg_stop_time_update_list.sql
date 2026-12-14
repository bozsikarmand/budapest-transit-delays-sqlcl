-- liquibase formatted sql
-- changeset KFG:1797265557882 stripComments:false  logicalFilePath:baseline/kfg/type_specs/kfg_stop_time_update_list.sql
-- sqlcl_snapshot src/database/kfg/type_specs/kfg_stop_time_update_list.sql:null:3b1e11344848ecbe330bfcee5913d4a10e13ebb2:create

create or replace type kfg.kfg_stop_time_update_list as
    table of kfg_stop_time_update;
/

