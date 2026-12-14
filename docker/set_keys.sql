-- docker/set_keys.sql - optional API keys from .env (run as KFG).
--   &1 = GROQ_API_KEY (empty: AI assistant stays without a key)
--   &2 = BKK_API_KEY  (empty or placeholder: no live collection, use demo data)
--   &3 = AOP_API_KEY  (empty: the PDF report page shows a message instead)
-- Key values are never printed.
set verify off define on serveroutput on feedback off
declare
  l_groq varchar2(400) := trim('&1');
  l_bkk  varchar2(400) := trim('&2');
  l_aop  varchar2(400) := trim('&3');
begin
  if l_groq is not null and l_groq not like 'ide_jon%' then
    apex_util.set_workspace(p_workspace => 'KFG');
    apex_credential.set_persistent_credentials(
      p_credential_static_id => 'kfg-groq-key',
      p_key   => 'Authorization',
      p_value => 'Bearer ' || l_groq);
    dbms_output.put_line('Groq credential set.');
  else
    dbms_output.put_line('GROQ_API_KEY not set: AI assistant is installed without a key (optional).');
  end if;
  if l_bkk is not null and l_bkk not like 'ide_jon%' then
    kfg_conf.set_api_key(l_bkk);
    dbms_output.put_line('BKK key set. Enable live collection with: ./run.sh sql, then @scripts/enable_jobs.sql');
  else
    dbms_output.put_line('BKK_API_KEY not set: no live collection; load demo data with ./run.sh demo.');
  end if;
  if l_aop is not null and l_aop not like 'ide_jon%' then
    merge into kfg_config c
    using (select 'AOP_API_KEY' as key from dual) s on (c.key = s.key)
    when matched then update set c.value = l_aop, c.is_secret = 1, c.updated_at = systimestamp
    when not matched then insert (key, value, is_secret) values ('AOP_API_KEY', l_aop, 1);
    dbms_output.put_line('AOP API key set.');
  else
    dbms_output.put_line('AOP_API_KEY not set: the PDF report is unavailable (optional).');
  end if;
  commit;
end;
/
