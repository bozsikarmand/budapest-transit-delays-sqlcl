-- liquibase formatted sql
-- changeset KFG:1797265557419 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_api_status.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_api_status.sql:null:0eba6651d04c62a170449704c9aa0ef3c00be29c:create

create table kfg.kfg_api_status (
    status_id   number(*, 0) generated always as identity minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 cache 20 noorder
    nocycle nokeep noscale not null enable,
    service     varchar2(32 byte) not null enable,
    checked_at  timestamp(6) not null enable,
    http_status number(*, 0),
    latency_ms  number(*, 0),
    ok_flag     number(*, 0) not null enable,
    note        varchar2(400 byte)
);

-- changeset KFG:1797265557525 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_api_status.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_api_status.sql:null:f3b33227f902bc53798b2b503148b1f6cfcb725f:create

alter table kfg.kfg_api_status add primary key ( status_id )
    using index enable;

