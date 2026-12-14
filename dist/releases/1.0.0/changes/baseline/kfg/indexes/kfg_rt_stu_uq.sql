-- liquibase formatted sql
-- changeset KFG:1797265555672 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_rt_stu_uq.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_rt_stu_uq.sql:null:40fd426da396b0d72846f79d89bb4c7d9757d4f9:create

create unique index kfg.kfg_rt_stu_uq on
    kfg.kfg_rt_stop_time_update (
        raw_id,
        trip_id,
    coalesce(stop_sequence,(-1)),
    coalesce(stop_id, '~') );

