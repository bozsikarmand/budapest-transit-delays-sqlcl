-- liquibase formatted sql
-- changeset KFG:1797265555866 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_rt_tu_ix1.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_rt_tu_ix1.sql:null:692c02d833985eaebc94e717df7f3f40146b068c:create

create index kfg.kfg_rt_tu_ix1 on
    kfg.kfg_rt_trip_update (
        trip_id,
        observed_at
    );

