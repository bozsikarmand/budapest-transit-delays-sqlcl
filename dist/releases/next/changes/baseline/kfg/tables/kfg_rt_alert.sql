-- liquibase formatted sql
-- changeset KFG:1797265557662 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_rt_alert.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_rt_alert.sql:null:991865b1d6ab0d7fc8a2e98e13fd3e585a39a3b6:create

create table kfg.kfg_rt_alert (
    alert_row_id     number(*, 0) generated always as identity minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 cache 20
    noorder nocycle nokeep noscale not null enable,
    raw_id           number(*, 0) not null enable,
    alert_id         varchar2(256 byte),
    cause            number(*, 0),
    effect           number(*, 0),
    header_text      varchar2(4000 byte),
    description_text varchar2(4000 byte),
    observed_at      timestamp(6) not null enable
);

-- changeset KFG:1797265557779 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_rt_alert.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_rt_alert.sql:null:9491f6f81d9f1609a4bd9d99853dbffd54c16a4c:create

alter table kfg.kfg_rt_alert
    add constraint kfg_rt_alert_uq unique ( raw_id,
                                            alert_id )
        using index enable;

-- changeset KFG:1797265557985 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_rt_alert.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_rt_alert.sql:null:20848ff385beeb36faceced3736d9f4c45bff13c:create

alter table kfg.kfg_rt_alert add primary key ( alert_row_id )
    using index enable;

