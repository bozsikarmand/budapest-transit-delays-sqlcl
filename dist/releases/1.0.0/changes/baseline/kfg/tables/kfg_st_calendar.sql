-- liquibase formatted sql
-- changeset KFG:1797265557594 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_st_calendar.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_st_calendar.sql:null:dc8bd547c84f2acc8c3627fb67a034035d1ee477:create

create table kfg.kfg_st_calendar (
    service_id varchar2(64 byte) not null enable,
    monday     number(*, 0),
    tuesday    number(*, 0),
    wednesday  number(*, 0),
    thursday   number(*, 0),
    friday     number(*, 0),
    saturday   number(*, 0),
    sunday     number(*, 0),
    start_date varchar2(8 byte),
    end_date   varchar2(8 byte)
);

-- changeset KFG:1797265557688 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_st_calendar.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_st_calendar.sql:null:a5b3b93f643c84f714c92a708f9cf5b5853ca0b7:create

alter table kfg.kfg_st_calendar
    add constraint kfg_st_calendar_pk primary key ( service_id )
        using index enable;

