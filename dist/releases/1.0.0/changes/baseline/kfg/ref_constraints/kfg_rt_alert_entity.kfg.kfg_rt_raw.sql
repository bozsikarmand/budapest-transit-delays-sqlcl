-- liquibase formatted sql
-- changeset KFG:1797265557316 stripComments:false  logicalFilePath:baseline/kfg/ref_constraints/kfg_rt_alert_entity.kfg.kfg_rt_raw.sql
-- sqlcl_snapshot src/database/kfg/ref_constraints/kfg_rt_alert_entity.kfg.kfg_rt_raw.sql:null:a0ccb55b5155c307f979657d479bf0b0ae5ff917:create

alter table kfg.kfg_rt_alert_entity
    add
        foreign key ( raw_id )
            references kfg.kfg_rt_raw ( raw_id )
        enable;

