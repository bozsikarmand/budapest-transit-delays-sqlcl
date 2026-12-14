-- liquibase formatted sql
-- changeset kfg:1797268362979 stripComments:false  logicalFilePath:aop-weekly-report/kfg/comments/kfg_report_cache.sql
-- sqlcl_snapshot src/database/kfg/comments/kfg_report_cache.sql:null:2700d77e352c3a546d8d6ad1a1cd0db84b5548ef:create

comment on table kfg.kfg_report_cache is
    'Rendered AOP reports, one per day: the public app must not spend the AOP print quota per visitor';

