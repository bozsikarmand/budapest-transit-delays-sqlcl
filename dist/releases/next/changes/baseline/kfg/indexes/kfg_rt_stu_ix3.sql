-- liquibase formatted sql
-- changeset KFG:1797265555648 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_rt_stu_ix3.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_rt_stu_ix3.sql:null:ebf6ec930563377404b9ee950284dbe8af37997c:create

create index kfg.kfg_rt_stu_ix3 on
    kfg.kfg_rt_stop_time_update (
        observed_at
    );

