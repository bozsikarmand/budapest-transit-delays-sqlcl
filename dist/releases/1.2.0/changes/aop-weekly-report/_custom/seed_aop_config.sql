-- liquibase formatted sql
-- changeset  SqlCl:1797268363907 stripComments:false logicalFilePath:_custom/seed_aop_config.sql
-- sqlcl_snapshot dist/releases/next/changes/aop-weekly-report/_custom/seed_aop_config.sql:null:null:custom






-- AOP settings for the weekly report. The API key row is created empty and
-- marked secret; docker/set_keys.sql fills it from .env. Idempotent: an
-- existing value is never overwritten.
merge into kfg_config c
using (select 'AOP_API_KEY' as key, cast(null as varchar2(4000)) as value, 1 as is_secret from dual
       union all
       select 'AOP_URL', 'https://api.apexofficeprint.com/', 0 from dual) s
on (c.key = s.key)
when not matched then insert (key, value, is_secret) values (s.key, s.value, s.is_secret);
commit;
