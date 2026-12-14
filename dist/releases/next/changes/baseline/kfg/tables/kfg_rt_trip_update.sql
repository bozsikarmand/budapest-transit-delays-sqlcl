-- liquibase formatted sql
-- changeset KFG:1797265557622 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_rt_trip_update.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_rt_trip_update.sql:null:fc3e0c8a4a68b7fb4beaf16c2ebbebd5b0d52b78:create

create table kfg.kfg_rt_trip_update (
    trip_update_id    number(*, 0) generated always as identity minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 cache
    20 noorder nocycle nokeep noscale not null enable,
    raw_id            number(*, 0) not null enable,
    entity_id         varchar2(256 byte),
    trip_id           varchar2(256 byte) not null enable,
    route_id          varchar2(64 byte),
    direction_id      number(*, 0),
    trip_start_date   varchar2(8 byte),
    trip_start_time   varchar2(8 byte),
    trip_schedule_rel number(*, 0),
    vehicle_id        varchar2(256 byte),
    vehicle_label     varchar2(256 byte),
    tu_timestamp      number(*, 0),
    tu_delay          number(*, 0),
    observed_at       timestamp(6) not null enable
);

-- changeset KFG:1797265557678 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_rt_trip_update.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_rt_trip_update.sql:null:00bb67f5c3a409648b97537112cd9cd4f8bb8603:create

alter table kfg.kfg_rt_trip_update
    add constraint kfg_rt_tu_uq unique ( raw_id,
                                         entity_id )
        using index enable;

-- changeset KFG:1797265557762 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_rt_trip_update.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_rt_trip_update.sql:null:594d747df17c4bbf91aa22c9fc87f6da4aff4b70:create

alter table kfg.kfg_rt_trip_update add primary key ( trip_update_id )
    using index enable;

