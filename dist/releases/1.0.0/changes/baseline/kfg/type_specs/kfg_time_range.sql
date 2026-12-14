-- liquibase formatted sql
-- changeset KFG:1797265557879 stripComments:false  logicalFilePath:baseline/kfg/type_specs/kfg_time_range.sql
-- sqlcl_snapshot src/database/kfg/type_specs/kfg_time_range.sql:null:5bce6da54fa4d647d285e5f804e81d70a6ef15c2:create

create or replace type kfg.kfg_time_range as object (
        start_ts integer,
        end_ts   integer
);
/

