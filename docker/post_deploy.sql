-- docker/post_deploy.sql - environment settings after an artifact deploy.
-- Run as KFG: @docker/post_deploy.sql <ntfy_topic or empty>
-- Not part of the release: these are per-environment values, not code.
set verify off define on serveroutput on feedback off
begin
  kfg_conf.set_value('NTFY_TOPIC', nvl(trim('&1'), null));
  commit;
end;
/
exec dbms_utility.compile_schema(schema => user, compile_all => false)
prompt Invalid objects (should be none):
select object_type, object_name from user_objects where status = 'INVALID' order by 1, 2;
