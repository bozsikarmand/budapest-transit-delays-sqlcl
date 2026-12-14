-- liquibase formatted sql
-- changeset KFG:1797265557568 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_st_stop_time.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_st_stop_time.sql:null:f88bd09d2fccf814ef981b8c09c91734b10e4b4e:create

create table kfg.kfg_st_stop_time (
    trip_id        varchar2(256 byte) not null enable,
    stop_sequence  number(*, 0) not null enable,
    stop_id        varchar2(64 byte) not null enable,
    arrival_time   varchar2(8 byte),
    departure_time varchar2(8 byte),
    arrival_secs   number(*, 0),
    departure_secs number(*, 0)
);

-- changeset KFG:1797265557707 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_st_stop_time.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_st_stop_time.sql:null:1093ce8d7216071c041076af02a83fd44af70e99:create

alter table kfg.kfg_st_stop_time
    add constraint kfg_st_stop_time_pk primary key ( trip_id,
                                                     stop_sequence )
        using index enable;

