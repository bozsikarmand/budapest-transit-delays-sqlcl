-- liquibase formatted sql
-- changeset KFG:1797265555686 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_daily_digest_ix1.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_daily_digest_ix1.sql:null:b3af56d9a39c11c6e4954c40f073ec3ada137d9c:create

create index kfg.kfg_daily_digest_ix1 on
    kfg.kfg_daily_digest (
        nap
    desc );

