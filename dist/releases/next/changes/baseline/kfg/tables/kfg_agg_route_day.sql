-- liquibase formatted sql
-- changeset KFG:1797265557454 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_agg_route_day.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_agg_route_day.sql:null:650e4125276c5c207335eafa44577a8df3e2c167:create

create table kfg.kfg_agg_route_day (
    route_id       varchar2(64 byte) not null enable,
    nap            date not null enable,
    obs_count      number(*, 0) default 0 not null enable,
    median_delay_s number,
    p90_delay_s    number,
    pct_gt5        number,
    score          number
);

-- changeset KFG:1797265557500 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_agg_route_day.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_agg_route_day.sql:null:686eb446b4d68174e1b110aedbedd680aebe79dc:create

alter table kfg.kfg_agg_route_day
    add constraint kfg_agg_route_day_pk primary key ( route_id,
                                                      nap )
        using index enable;

