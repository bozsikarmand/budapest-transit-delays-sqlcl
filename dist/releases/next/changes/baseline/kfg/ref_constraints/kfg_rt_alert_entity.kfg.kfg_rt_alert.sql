-- liquibase formatted sql
-- changeset KFG:1797265557322 stripComments:false  logicalFilePath:baseline/kfg/ref_constraints/kfg_rt_alert_entity.kfg.kfg_rt_alert.sql
-- sqlcl_snapshot src/database/kfg/ref_constraints/kfg_rt_alert_entity.kfg.kfg_rt_alert.sql:null:e35368b2d9d2548f49692933c43cef954ff1575c:create

alter table kfg.kfg_rt_alert_entity
    add
        foreign key ( alert_row_id )
            references kfg.kfg_rt_alert ( alert_row_id )
        enable;

