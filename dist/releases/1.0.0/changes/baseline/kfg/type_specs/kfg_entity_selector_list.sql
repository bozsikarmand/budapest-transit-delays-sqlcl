-- liquibase formatted sql
-- changeset KFG:1797265557755 stripComments:false  logicalFilePath:baseline/kfg/type_specs/kfg_entity_selector_list.sql
-- sqlcl_snapshot src/database/kfg/type_specs/kfg_entity_selector_list.sql:null:e70d5b3a03d1658d0d05359b288746ba94f5a10c:create

create or replace type kfg.kfg_entity_selector_list as
    table of kfg_entity_selector;
/

