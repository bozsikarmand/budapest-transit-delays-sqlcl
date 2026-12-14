-- liquibase formatted sql
-- changeset KFG:1797265557727 stripComments:false  logicalFilePath:baseline/kfg/type_specs/kfg_proto_field_list.sql
-- sqlcl_snapshot src/database/kfg/type_specs/kfg_proto_field_list.sql:null:c84d271de6cb74fdeb215728d519b9ffd671eea0:create

create or replace type kfg.kfg_proto_field_list as
    table of kfg_proto_field;
/

