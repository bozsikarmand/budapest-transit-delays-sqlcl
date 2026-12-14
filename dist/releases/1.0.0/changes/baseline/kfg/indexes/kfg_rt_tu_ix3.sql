-- liquibase formatted sql
-- changeset KFG:1797265555857 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_rt_tu_ix3.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_rt_tu_ix3.sql:null:8bf87a7828281f3ab7553bfe07d34ccac7fdbffe:create

create index kfg.kfg_rt_tu_ix3 on
    kfg.kfg_rt_trip_update (
        observed_at
    );

