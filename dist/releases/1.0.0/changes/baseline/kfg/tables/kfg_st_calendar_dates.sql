-- liquibase formatted sql
-- changeset KFG:1797265557587 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_st_calendar_dates.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_st_calendar_dates.sql:null:07086428ca8358e06605a342e42e224569af3f0c:create

create table kfg.kfg_st_calendar_dates (
    service_id     varchar2(64 byte) not null enable,
    date_str       varchar2(8 byte) not null enable,
    exception_type number(*, 0) not null enable
);

-- changeset KFG:1797265557692 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_st_calendar_dates.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_st_calendar_dates.sql:null:4de5e5000d6fb034af0c7f05f758f245bb9618c3:create

alter table kfg.kfg_st_calendar_dates
    add constraint kfg_st_caldates_pk primary key ( service_id,
                                                    date_str )
        using index enable;

