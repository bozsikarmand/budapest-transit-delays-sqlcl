-- liquibase formatted sql
-- changeset KFG:1797265555695 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_rt_stu_ix4.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_rt_stu_ix4.sql:null:9d543117d4acaca743ea1cf89862f7a6e999906b:create

create index kfg.kfg_rt_stu_ix4 on
    kfg.kfg_rt_stop_time_update (
        trip_id,
        stop_id,
        observed_at
    );

