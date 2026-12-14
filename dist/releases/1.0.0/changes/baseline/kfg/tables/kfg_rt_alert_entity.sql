-- liquibase formatted sql
-- changeset KFG:1797265557654 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_rt_alert_entity.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_rt_alert_entity.sql:null:9953a2acc03456ec39855de2d80ad5092b5b2c07:create

create table kfg.kfg_rt_alert_entity (
    alert_entity_id number(*, 0) generated always as identity minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 cache 20
    noorder nocycle nokeep noscale not null enable,
    raw_id          number(*, 0) not null enable,
    alert_row_id    number(*, 0) not null enable,
    agency_id       varchar2(64 byte),
    route_id        varchar2(64 byte),
    route_type      number(*, 0),
    trip_id         varchar2(256 byte),
    stop_id         varchar2(64 byte),
    affects_chosen  number(*, 0) default 0 not null enable
);

-- changeset KFG:1797265557666 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_rt_alert_entity.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_rt_alert_entity.sql:null:8139b18e751193ae3f7e6f1d2c1926358c25d131:create

alter table kfg.kfg_rt_alert_entity add primary key ( alert_entity_id )
    using index enable;

