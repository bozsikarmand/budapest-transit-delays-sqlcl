-- liquibase formatted sql
-- changeset KFG:1797265557462 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_agg_missing.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_agg_missing.sql:null:04953e5bdd024d3c623783ea3df4025865101a29:create

create table kfg.kfg_agg_missing (
    route_id        varchar2(64 byte) not null enable,
    nap             date not null enable,
    ora             number(*, 0) not null enable,
    scheduled_trips number(*, 0) default 0 not null enable,
    observed_trips  number(*, 0) default 0 not null enable,
    missing_trips   number(*, 0) default 0 not null enable,
    obs_count       number(*, 0) default 0 not null enable
);

-- changeset KFG:1797265557494 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_agg_missing.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_agg_missing.sql:null:9fa772767dc939b24462c84337444e8b2a3f45e9:create

alter table kfg.kfg_agg_missing
    add constraint kfg_agg_missing_pk
        primary key ( route_id,
                      nap,
                      ora )
            using index enable;

