-- liquibase formatted sql
-- changeset KFG:1797268362946 stripComments:false  logicalFilePath:aop-weekly-report/kfg/tables/kfg_report_cache.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_report_cache.sql:null:0ab76ca21f9c2237b63ba1431a642a2b341317d6:create

create table kfg.kfg_report_cache (
    report_day  date not null enable,
    days        number(3, 0) not null enable,
    output_type varchar2(10 byte) not null enable,
    content     blob not null enable,
    created_at  timestamp(6) default systimestamp not null enable
);

-- changeset KFG:1797268362992 stripComments:false  logicalFilePath:aop-weekly-report/kfg/tables/kfg_report_cache.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_report_cache.sql:null:6a0bceeee300db632c046728a60d6e832dc51f5f:create

alter table kfg.kfg_report_cache
    add constraint kfg_report_cache_pk
        primary key ( report_day,
                      days,
                      output_type )
            using index enable;

