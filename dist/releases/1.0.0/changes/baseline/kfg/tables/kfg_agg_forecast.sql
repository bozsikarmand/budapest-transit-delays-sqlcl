-- liquibase formatted sql
-- changeset KFG:1797265557476 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_agg_forecast.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_agg_forecast.sql:null:5cfef32a6ef1c0ddcbfcbe2a4d479e4e4b5da3b9:create

create table kfg.kfg_agg_forecast (
    route_id        varchar2(64 byte) not null enable,
    nap             date not null enable,
    ora             number(*, 0) not null enable,
    med_abs_err_s   number,
    avg_abs_err_s   number,
    within_1min_pct number,
    obs_count       number(*, 0) default 0 not null enable
);

-- changeset KFG:1797265557484 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_agg_forecast.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_agg_forecast.sql:null:ada0b7163065a7ec0b9488f9b88e5397e8c79fe7:create

alter table kfg.kfg_agg_forecast
    add constraint kfg_agg_forecast_pk
        primary key ( route_id,
                      nap,
                      ora )
            using index enable;

