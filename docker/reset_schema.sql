-- docker/reset_schema.sql - drops the KFG workspace and schema (run as SYS in
-- the PDB). Used to prove that a release artifact installs on an empty target.
set serveroutput on
whenever sqlerror exit failure
begin
  apex_instance_admin.remove_workspace(p_workspace => 'KFG', p_drop_users => 'N', p_drop_tablespaces => 'N');
  dbms_output.put_line('Workspace KFG removed.');
exception when others then
  dbms_output.put_line('Workspace KFG not removed: ' || sqlerrm);
end;
/
begin
  for j in (select job_name from dba_scheduler_jobs where owner = 'KFG') loop
    dbms_scheduler.drop_job('KFG.' || j.job_name, force => true);
  end loop;
  execute immediate 'drop user kfg cascade';
  dbms_output.put_line('User KFG dropped.');
exception when others then
  if sqlcode != -1918 then raise; end if;
end;
/
