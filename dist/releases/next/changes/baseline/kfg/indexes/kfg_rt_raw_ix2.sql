-- liquibase formatted sql
-- changeset KFG:1797265555660 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_rt_raw_ix2.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_rt_raw_ix2.sql:null:a1646722e8c243860d4b8ad0f07b38d323457ad8:create

create index kfg.kfg_rt_raw_ix2 on
    kfg.kfg_rt_raw (
        feed_type,
        fetched_at
    );

