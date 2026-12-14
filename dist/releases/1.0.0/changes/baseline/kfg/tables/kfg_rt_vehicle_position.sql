-- liquibase formatted sql
-- changeset KFG:1797265557612 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_rt_vehicle_position.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_rt_vehicle_position.sql:null:685c178259ff77b3ec37b1056072072f612abcb5:create

create table kfg.kfg_rt_vehicle_position (
    vehicle_pos_id        number(*, 0) generated always as identity minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 cache
    20 noorder nocycle nokeep noscale not null enable,
    raw_id                number(*, 0) not null enable,
    entity_id             varchar2(256 byte),
    trip_id               varchar2(256 byte),
    route_id              varchar2(64 byte),
    direction_id          number(*, 0),
    trip_start_date       varchar2(8 byte),
    trip_schedule_rel     number(*, 0),
    vehicle_id            varchar2(64 byte) not null enable,
    vehicle_label         varchar2(256 byte),
    latitude              binary_double,
    longitude             binary_double,
    bearing               binary_double,
    speed                 binary_double,
    current_stop_sequence number(*, 0),
    stop_id               varchar2(64 byte),
    current_status        number(*, 0),
    vp_timestamp          number(*, 0),
    congestion_level      number(*, 0),
    occupancy_status      number(*, 0),
    observed_at           timestamp(6) not null enable
);

-- changeset KFG:1797265557683 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_rt_vehicle_position.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_rt_vehicle_position.sql:null:0b47bcdd91808943be1d804b997f1871c99f2f45:create

alter table kfg.kfg_rt_vehicle_position
    add constraint kfg_rt_vp_uq unique ( raw_id,
                                         vehicle_id )
        using index enable;

-- changeset KFG:1797265557758 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_rt_vehicle_position.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_rt_vehicle_position.sql:null:9a21fc067bdc63c15fef60215ed1fddd079b9461:create

alter table kfg.kfg_rt_vehicle_position add primary key ( vehicle_pos_id )
    using index enable;

