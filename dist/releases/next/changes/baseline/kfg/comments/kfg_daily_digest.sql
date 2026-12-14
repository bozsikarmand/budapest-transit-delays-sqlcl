-- liquibase formatted sql
-- changeset kfg:1797265555733 stripComments:false  logicalFilePath:baseline/kfg/comments/kfg_daily_digest.sql
-- sqlcl_snapshot src/database/kfg/comments/kfg_daily_digest.sql:null:66708733b1844a063bd3c380db0201d31c74e6b1:create

comment on table kfg.kfg_daily_digest is
    'Napi osszefoglalo (KFG_DIGEST job); az app kezdolapjan lathato';

