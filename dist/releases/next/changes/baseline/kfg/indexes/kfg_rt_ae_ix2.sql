-- liquibase formatted sql
-- changeset KFG:1797265555665 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_rt_ae_ix2.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_rt_ae_ix2.sql:null:4e82b0aff9032bd82bedcca1788bd08c8511c66d:create

create index kfg.kfg_rt_ae_ix2 on
    kfg.kfg_rt_alert_entity (
        alert_row_id
    );

