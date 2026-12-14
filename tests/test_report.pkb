create or replace package body kfg_test_report as

  c_route constant varchar2(64) := 'R-REP';

  procedure run is
    l_today    date := trunc(cast(systimestamp at time zone 'Europe/Budapest' as date));
    l_cur      sys_refcursor;
    l_data     sys_refcursor;
    l_routes   sys_refcursor;
    l_filename varchar2(200);
    l_title    varchar2(200);
    l_from     varchar2(20);
    l_to       varchar2(20);
    l_gen      varchar2(30);
    l_route    varchar2(64);
    l_days     number;
    l_obs      varchar2(40);
    l_median   number;
    l_p90      number;
    l_pct      varchar2(20);
    l_score    varchar2(20);
    l_found    boolean := false;
    l_blob     blob;
  begin
    dbms_output.put_line('== kfg_test_report ==');

    -- napok korlatozasa 1..60 kozott
    kfg_test.assert_true('data_sql: 0 nap -> 1', instr(kfg_report.data_sql(0), ' - 1, ') > 0);
    kfg_test.assert_true('data_sql: 999 nap -> 60', instr(kfg_report.data_sql(999), ' - 60, ') > 0);

    -- adatforras: tegnapi es tegnapelotti teszt-aggregatum egy teszt-vonalra
    insert into kfg_st_route values (c_route, 'BKK', 'T1REP', 'Teszt riport', 0);
    insert into kfg_agg_route_day (route_id, nap, obs_count, median_delay_s, p90_delay_s, pct_gt5, score)
    values (c_route, l_today - 1, 100, 60, 300, 10, 80);
    insert into kfg_agg_route_day (route_id, nap, obs_count, median_delay_s, p90_delay_s, pct_gt5, score)
    values (c_route, l_today - 2, 300, 120, 500, 20, 70);
    -- ma: nem szamit bele (csak lezart napok)
    insert into kfg_agg_route_day (route_id, nap, obs_count, median_delay_s, p90_delay_s, pct_gt5, score)
    values (c_route, l_today, 999, 999, 999, 99, 1);

    open l_cur for kfg_report.data_sql(7);
    fetch l_cur into l_filename, l_data;
    kfg_test.assert_eq('data_sql: filename', 'kfg-weekly-report', l_filename);
    fetch l_data into l_title, l_from, l_to, l_gen, l_routes;
    kfg_test.assert_eq('data_sql: idoszak vege tegnap', to_char(l_today - 1, 'YYYY.MM.DD.'), l_to);
    loop
      fetch l_routes into l_route, l_days, l_obs, l_median, l_p90, l_pct, l_score;
      exit when l_routes%notfound;
      if l_route = 'T1REP' then
        l_found := true;
        kfg_test.assert_eq('data_sql: 2 lezart nap', 2, l_days);
        kfg_test.assert_eq('data_sql: atlag median 90', 90, l_median);
        kfg_test.assert_eq('data_sql: atlag p90 400', 400, l_p90);
        kfg_test.assert_eq('data_sql: pontszam magyar formatumban', '75,0', l_score);
        kfg_test.assert_eq('data_sql: megfigyelesszam', '400', l_obs);
      end if;
    end loop;
    close l_routes; close l_data; close l_cur;
    kfg_test.assert_true('data_sql: teszt-vonal benne', l_found);

    -- sablon: base64 statikus fajl, visszafejtve docx (zip: PK)
    kfg_test.assert_eq('sablon: docx (PK)', 'PK', utl_raw.cast_to_varchar2(utl_raw.substr(
      utl_encode.base64_decode(utl_raw.cast_to_raw(dbms_lob.substr(kfg_report.template_base64, 4, 1))), 1, 2)));

    -- cache: ha van mai sor, AOP-hivas nelkul azt adja vissza
    insert into kfg_report_cache (report_day, days, output_type, content)
    values (l_today, 99, 'pdf', utl_raw.cast_to_raw('CACHED'));
    kfg_test.assert_eq('cache: mai sor visszaadva', 'CACHED',
                       utl_raw.cast_to_varchar2(kfg_report.cached(99, 'pdf')));
    rollback;

    -- AOP: csak ha telepitve es van kulcs (CI-ban nincs); a cache miatt
    -- naponta legfeljebb egy nyomtatas
    if kfg_report.aop_installed and kfg_report.api_key_configured then
      l_blob := kfg_report.cached(7, 'pdf');
      kfg_test.assert_eq('AOP: PDF keszult', '%PDF',
                         utl_raw.cast_to_varchar2(dbms_lob.substr(l_blob, 4, 1)));
    else
      dbms_output.put_line('  SKIP AOP-hivas: nincs telepitve vagy nincs AOP_API_KEY');
    end if;
  exception
    when others then
      rollback;
      raise;
  end run;

end kfg_test_report;
/
