-- liquibase formatted sql
-- changeset KFG:1797265555827 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_st_st_ix2.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_st_st_ix2.sql:null:f6b27409f1399973cfb64e8dbaa8fb8f85725fee:create

create index kfg.kfg_st_st_ix2 on
    kfg.kfg_st_stop_time (
        stop_id
    );

