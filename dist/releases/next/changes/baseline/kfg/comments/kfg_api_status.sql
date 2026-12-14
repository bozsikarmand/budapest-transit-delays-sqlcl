-- liquibase formatted sql
-- changeset kfg:1797265555605 stripComments:false  logicalFilePath:baseline/kfg/comments/kfg_api_status.sql
-- sqlcl_snapshot src/database/kfg/comments/kfg_api_status.sql:null:f29caeee59864af205a58b62d548c2c8873bd7ae:create

comment on table kfg.kfg_api_status is
    'Kulso API-k egeszsegugyi probenak (KFG_PROBE_APIS job irja)';

comment on column kfg.kfg_api_status.service is
    'GROQ | NTFY | OPENMETEO';

