create or replace package body kfg_test_conf as

  c_plain  constant varchar2(100) := 'TEST_CONF_PLAIN';
  c_secret constant varchar2(100) := 'TEST_CONF_SECRET';

  function safe_value(p_key in varchar2) return varchar2 is
    l_value kfg_vw_config_safe.value%type;
  begin
    select value into l_value from kfg_vw_config_safe where key = p_key;
    return l_value;
  end safe_value;

  function is_secret(p_key in varchar2) return number is
    l_flag kfg_config.is_secret%type;
  begin
    select is_secret into l_flag from kfg_config where key = p_key;
    return l_flag;
  end is_secret;

  procedure run is
    l_leaks integer;
  begin
    dbms_output.put_line('== kfg_test_conf ==');

    -- nem titkos ertek: a nezet megmutatja
    kfg_conf.set_value(c_plain, 'latszik');
    kfg_test.assert_eq('safe nezet: nem titkos ertek latszik', 'latszik', safe_value(c_plain));

    -- titkos ertek: a nezet elrejti, set_value nem torli a jelzot
    insert into kfg_config (key, value, is_secret) values (c_secret, 'rejtett', 1);
    kfg_test.assert_eq('safe nezet: titkos ertek rejtve', '<titok>', safe_value(c_secret));
    kfg_conf.set_value(c_secret, 'uj-rejtett');
    kfg_test.assert_eq('set_value: titkos jelzo megmarad', 1, is_secret(c_secret));
    kfg_test.assert_eq('set_value: ertek frissult', 'uj-rejtett', kfg_conf.get_value(c_secret));

    -- az ntfy-tema feliratkozasi jog: titkosnak kell lennie
    kfg_test.assert_eq('NTFY_TOPIC titkos', 1, is_secret('NTFY_TOPIC'));
    select count(*) into l_leaks
      from kfg_vw_config_safe v join kfg_config c on c.key = v.key
     where c.is_secret = 1 and nvl(v.value, '-') <> '<titok>';
    kfg_test.assert_eq('safe nezet: egy titkos ertek sem latszik', 0, l_leaks);

    rollback;
  exception
    when others then
      rollback;
      raise;
  end run;

end kfg_test_conf;
/
