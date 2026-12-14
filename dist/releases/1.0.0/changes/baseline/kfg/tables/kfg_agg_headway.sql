-- liquibase formatted sql
-- changeset KFG:1797265557469 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_agg_headway.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_agg_headway.sql:null:bd019c8dcfd75e46cebe83bad4413e0cedc7c38d:create

create table kfg.kfg_agg_headway (
    route_id         varchar2(64 byte) not null enable,
    nap              date not null enable,
    slot             date not null enable,
    direction_id     number(*, 0),
    headway_avg_s    number,
    headway_stddev_s number,
    cv               number,
    extra_wait_s     number,
    events_count     number(*, 0) default 0 not null enable
);

-- changeset KFG:1797265557488 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_agg_headway.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_agg_headway.sql:null:bb78f2128cca76a2de16b04996f6d08e6e0ceece:create

alter table kfg.kfg_agg_headway
    add constraint kfg_agg_headway_pk
        primary key ( route_id,
                      nap,
                      slot,
                      direction_id )
            using index enable;

