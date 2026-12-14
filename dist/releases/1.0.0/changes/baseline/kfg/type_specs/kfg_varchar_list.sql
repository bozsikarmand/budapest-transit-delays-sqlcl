-- liquibase formatted sql
-- changeset KFG:1797265557864 stripComments:false  logicalFilePath:baseline/kfg/type_specs/kfg_varchar_list.sql
-- sqlcl_snapshot src/database/kfg/type_specs/kfg_varchar_list.sql:null:041642577ed65c1be3a54ef7e5aece9d8ddf243f:create

create or replace type kfg.kfg_varchar_list as
    table of varchar2(4000);
/

