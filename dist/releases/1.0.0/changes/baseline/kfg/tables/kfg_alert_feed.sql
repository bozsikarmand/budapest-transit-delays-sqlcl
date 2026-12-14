-- liquibase formatted sql
-- changeset KFG:1797265557427 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_alert_feed.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_alert_feed.sql:null:72598a2cc9443b45006db544f2eb38e8322a08fa:create

create table kfg.kfg_alert_feed (
    alert_id       number(*, 0) generated always as identity minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 cache 20
    noorder nocycle nokeep noscale not null enable,
    route_id       varchar2(64 byte) not null enable,
    nap            date not null enable,
    ora            number(*, 0) not null enable,
    hourly_pct_gt5 number,
    daily_pct_gt5  number,
    created_at     timestamp(6) not null enable
);

-- changeset KFG:1797265557521 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_alert_feed.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_alert_feed.sql:null:b04b17ed11966340086846bebdeeb8ecd24b6e15:create

alter table kfg.kfg_alert_feed
    add constraint kfg_alert_feed_uq
        unique ( route_id,
                 nap,
                 ora )
            using index enable;

-- changeset KFG:1797265557580 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_alert_feed.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_alert_feed.sql:null:3d9eeb384adc81bd3418f268538f685d3d92fb2b:create

alter table kfg.kfg_alert_feed add primary key ( alert_id )
    using index enable;

