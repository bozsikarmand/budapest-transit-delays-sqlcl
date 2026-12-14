-- liquibase formatted sql
-- changeset KFG:1797265557645 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_rt_raw.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_rt_raw.sql:null:53d7b4d17437b0448e629758273fe2fbf4e02ffc:create

create table kfg.kfg_rt_raw (
    raw_id         number(*, 0) generated always as identity minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 cache 20
    noorder nocycle nokeep noscale not null enable,
    feed_type      varchar2(20 byte) not null enable,
    fetched_at     timestamp(6) default systimestamp not null enable,
    http_status    number(*, 0),
    feed_timestamp number(*, 0),
    payload        blob,
    payload_bytes  number(*, 0),
    error_msg      varchar2(4000 byte),
    parse_status   varchar2(10 byte) default 'NEW' not null enable,
    parsed_at      timestamp(6),
    entities_count number(*, 0),
    skipped_count  number(*, 0)
);

-- changeset KFG:1797265557670 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_rt_raw.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_rt_raw.sql:null:4bb812f332432cc74d937ccfdf5790861c513115:create

alter table kfg.kfg_rt_raw
    add constraint kfg_rt_raw_ck
        check ( parse_status in ( 'NEW', 'OK', 'ERROR', 'DUPLICATE' ) ) enable;

-- changeset KFG:1797265557771 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_rt_raw.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_rt_raw.sql:null:269058d5bec75e06cba26eba2e2d63efd53b76ef:create

alter table kfg.kfg_rt_raw add primary key ( raw_id )
    using index enable;

