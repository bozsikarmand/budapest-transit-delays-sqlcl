-- liquibase formatted sql
-- changeset KFG:1797265557435 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_agg_stop_day.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_agg_stop_day.sql:null:cd133b110a1a35e0de2d0c22f1b35d97c35e746a:create

create table kfg.kfg_agg_stop_day (
    route_id       varchar2(64 byte) not null enable,
    nap            date not null enable,
    stop_id        varchar2(64 byte) not null enable,
    obs_count      number(*, 0) default 0 not null enable,
    avg_keses_s    number,
    median_keses_s number,
    p90_keses_s    number,
    pct_gt5        number
);

-- changeset KFG:1797265557516 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_agg_stop_day.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_agg_stop_day.sql:null:a211e2329fa251776ce005a712994fcae54ccf75:create

alter table kfg.kfg_agg_stop_day
    add constraint kfg_agg_stop_day_pk
        primary key ( route_id,
                      nap,
                      stop_id )
            using index enable;

