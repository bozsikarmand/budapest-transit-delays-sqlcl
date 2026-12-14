-- liquibase formatted sql
-- changeset KFG:1797265555614 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_rt_ae_ix1.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_rt_ae_ix1.sql:null:065c9dd8b38eef60e7ed78ce28efdb4903113430:create

create index kfg.kfg_rt_ae_ix1 on
    kfg.kfg_rt_alert_entity (
        route_id
    );

