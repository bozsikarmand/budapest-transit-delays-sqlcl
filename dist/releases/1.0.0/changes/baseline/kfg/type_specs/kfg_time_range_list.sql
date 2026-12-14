-- liquibase formatted sql
-- changeset KFG:1797265557875 stripComments:false  logicalFilePath:baseline/kfg/type_specs/kfg_time_range_list.sql
-- sqlcl_snapshot src/database/kfg/type_specs/kfg_time_range_list.sql:null:8cf9dbc89309a9238f1b4e2e9494ba7ba5aa625e:create

create or replace type kfg.kfg_time_range_list as
    table of kfg_time_range;
/

