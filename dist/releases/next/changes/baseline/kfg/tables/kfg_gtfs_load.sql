-- liquibase formatted sql
-- changeset KFG:1797265557395 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_gtfs_load.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_gtfs_load.sql:null:b7b4be45b7fb9a677d2efd2324da839e66aee6ef:create

create table kfg.kfg_gtfs_load (
    load_id        number(*, 0) generated always as identity minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 cache 20
    noorder nocycle nokeep noscale not null enable,
    raw_id         number(*, 0) not null enable,
    loaded_at      timestamp(6) default systimestamp not null enable,
    feed_version   varchar2(64 byte),
    gtfs_version   varchar2(20 byte),
    payload_sha256 raw(32)
);

-- changeset KFG:1797265557542 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_gtfs_load.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_gtfs_load.sql:null:0e0d91b9169cedea7bd0681453ca8beff6750a50:create

alter table kfg.kfg_gtfs_load add primary key ( load_id )
    using index enable;

