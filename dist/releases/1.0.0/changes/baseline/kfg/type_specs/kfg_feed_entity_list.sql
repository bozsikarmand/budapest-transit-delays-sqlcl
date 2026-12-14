-- liquibase formatted sql
-- changeset KFG:1797265557739 stripComments:false  logicalFilePath:baseline/kfg/type_specs/kfg_feed_entity_list.sql
-- sqlcl_snapshot src/database/kfg/type_specs/kfg_feed_entity_list.sql:null:e6614d94d1c891a7c07d792986237bf92f1c687e:create

create or replace type kfg.kfg_feed_entity_list as
    table of kfg_feed_entity;
/

