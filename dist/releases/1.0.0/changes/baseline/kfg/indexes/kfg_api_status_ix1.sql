-- liquibase formatted sql
-- changeset KFG:1797265555708 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_api_status_ix1.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_api_status_ix1.sql:null:b04caeb995df7a9da4c842f947e477c090db0e1c:create

create index kfg.kfg_api_status_ix1 on
    kfg.kfg_api_status (
        service,
        checked_at
    desc );

