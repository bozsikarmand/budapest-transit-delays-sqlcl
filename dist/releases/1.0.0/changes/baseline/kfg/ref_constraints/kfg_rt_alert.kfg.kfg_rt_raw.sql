-- liquibase formatted sql
-- changeset KFG:1797265557328 stripComments:false  logicalFilePath:baseline/kfg/ref_constraints/kfg_rt_alert.kfg.kfg_rt_raw.sql
-- sqlcl_snapshot src/database/kfg/ref_constraints/kfg_rt_alert.kfg.kfg_rt_raw.sql:null:cea749a17ddc3e215524f8dbf54984099c554abe:create

alter table kfg.kfg_rt_alert
    add
        foreign key ( raw_id )
            references kfg.kfg_rt_raw ( raw_id )
        enable;

