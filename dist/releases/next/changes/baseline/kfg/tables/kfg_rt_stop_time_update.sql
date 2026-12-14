-- liquibase formatted sql
-- changeset KFG:1797265557633 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_rt_stop_time_update.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_rt_stop_time_update.sql:null:d1d099859460e0735edcd6c07bb1c46fe97a8e9e:create

create table kfg.kfg_rt_stop_time_update (
    stu_id                number(*, 0) generated always as identity minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 cache
    20 noorder nocycle nokeep noscale not null enable,
    raw_id                number(*, 0) not null enable,
    trip_id               varchar2(256 byte) not null enable,
    stop_sequence         number(*, 0),
    stop_id               varchar2(64 byte),
    arrival_delay         number(*, 0),
    arrival_time          number(*, 0),
    arrival_uncertainty   number(*, 0),
    departure_delay       number(*, 0),
    departure_time        number(*, 0),
    departure_uncertainty number(*, 0),
    schedule_relationship number(*, 0),
    sched_arrival_time    number(*, 0),
    sched_departure_time  number(*, 0),
    observed_at           timestamp(6) not null enable
);

-- changeset KFG:1797265557674 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_rt_stop_time_update.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_rt_stop_time_update.sql:null:79edb19a62daaa734f65d7f8e0e046c57f55c425:create

alter table kfg.kfg_rt_stop_time_update add primary key ( stu_id )
    using index enable;

