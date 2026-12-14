-- liquibase formatted sql
-- changeset KFG:1797265557404 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_daily_digest.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_daily_digest.sql:null:b226174f8eaaf6d7c5cac5bcaf133e48a1582675:create

create table kfg.kfg_daily_digest (
    digest_id         number(*, 0) generated always as identity minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 cache
    20 noorder nocycle nokeep noscale not null enable,
    nap               date not null enable,
    created_at        timestamp(6) not null enable,
    atlag_median_perc number,
    legjobb_vonal     varchar2(64 byte),
    legjobb_perc      number,
    legrosszabb_vonal varchar2(64 byte),
    legrosszabb_perc  number,
    hianyzo_jaratok   number(*, 0),
    riasztasok        number(*, 0),
    szoveg            varchar2(4000 byte) not null enable
);

-- changeset KFG:1797265557537 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_daily_digest.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_daily_digest.sql:null:6aad37ca9c9992b4192cf3cb0e9d870b302a4604:create

alter table kfg.kfg_daily_digest add primary key ( digest_id )
    using index enable;

