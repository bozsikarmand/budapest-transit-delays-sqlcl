-- liquibase formatted sql
-- changeset KFG:1797265557448 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_agg_route_hour.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_agg_route_hour.sql:null:58ef6ad7794d864a65f5f96941d9d698580a7d1e:create

create table kfg.kfg_agg_route_hour (
    route_id         varchar2(64 byte) not null enable,
    nap              date not null enable,
    ora              number(*, 0) not null enable,
    obs_count        number(*, 0) default 0 not null enable,
    tu_count         number(*, 0) default 0 not null enable,
    median_dep_delay number,
    p90_dep_delay    number,
    avg_dep_delay    number,
    pct_dep_gt5      number
);

-- changeset KFG:1797265557507 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_agg_route_hour.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_agg_route_hour.sql:null:67e60621c7a51a55e0057e942ee7aad5c02ca598:create

alter table kfg.kfg_agg_route_hour
    add constraint kfg_agg_route_hour_pk
        primary key ( route_id,
                      nap,
                      ora )
            using index enable;

