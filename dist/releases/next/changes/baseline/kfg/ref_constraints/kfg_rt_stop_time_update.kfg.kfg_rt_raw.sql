-- liquibase formatted sql
-- changeset KFG:1797265557311 stripComments:false  logicalFilePath:baseline/kfg/ref_constraints/kfg_rt_stop_time_update.kfg.kfg_rt_raw.sql
-- sqlcl_snapshot src/database/kfg/ref_constraints/kfg_rt_stop_time_update.kfg.kfg_rt_raw.sql:null:8be521f1a98b26526612abd2c94f15998f10e461:create

alter table kfg.kfg_rt_stop_time_update
    add
        foreign key ( raw_id )
            references kfg.kfg_rt_raw ( raw_id )
        enable;

