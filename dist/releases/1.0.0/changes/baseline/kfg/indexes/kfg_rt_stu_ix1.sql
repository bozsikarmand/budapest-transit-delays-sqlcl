-- liquibase formatted sql
-- changeset KFG:1797265555654 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_rt_stu_ix1.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_rt_stu_ix1.sql:null:77bc940e52a329505de2106fbf17eeb583bf44a2:create

create index kfg.kfg_rt_stu_ix1 on
    kfg.kfg_rt_stop_time_update (
        stop_id,
        observed_at
    );

