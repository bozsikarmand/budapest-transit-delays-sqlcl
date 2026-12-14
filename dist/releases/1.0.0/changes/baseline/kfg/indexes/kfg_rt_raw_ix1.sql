-- liquibase formatted sql
-- changeset KFG:1797265555681 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_rt_raw_ix1.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_rt_raw_ix1.sql:null:390b3dbd0697d70c5e4620b9c9afd6f987132bcb:create

create index kfg.kfg_rt_raw_ix1 on
    kfg.kfg_rt_raw (
        parse_status,
        feed_type,
        raw_id
    );

