-- liquibase formatted sql
-- changeset KFG:1797268362930 stripComments:false  logicalFilePath:aop-weekly-report/kfg/package_bodies/kfg_report.sql
-- sqlcl_snapshot src/database/kfg/package_bodies/kfg_report.sql:null:07a06c045becd0e8b74eaa44f6b0e7cc9f0db90b:create

create or replace package body kfg.kfg_report as

    function bp_today return date is
    begin
        return trunc(cast(systimestamp at time zone 'Europe/Budapest' as date));
    end bp_today;

    function data_sql (
        p_days in pls_integer default 7
    ) return clob is

        l_days pls_integer := greatest(1,
                                       least(
                                          nvl(p_days, 7),
                                          60
                                      ));
    begin
    -- l_days is an integer, so concatenating it cannot inject SQL
        return q'[select 'kfg-weekly-report' as "filename",
  cursor(
    select 'Heti késési riport' as "title",
           to_char(trunc(cast(systimestamp at time zone 'Europe/Budapest' as date)) - ]'
               || l_days
               || q'[, 'YYYY.MM.DD.') as "period_from",
           to_char(trunc(cast(systimestamp at time zone 'Europe/Budapest' as date)) - 1, 'YYYY.MM.DD.') as "period_to",
           to_char(systimestamp at time zone 'Europe/Budapest', 'YYYY.MM.DD. HH24:MI') as "generated",
           cursor(
             select r.route_short_name                          as "route",
                    count(*)                                    as "days",
                    to_char(sum(d.obs_count), 'FM999G999G999')  as "obs",
                    round(avg(d.median_delay_s))                as "median",
                    round(avg(d.p90_delay_s))                   as "p90",
                    to_char(round(avg(d.pct_gt5), 1), 'FM990D0') as "pct_gt5",
                    to_char(round(avg(d.score), 1), 'FM990D0')   as "score"
               from kfg_agg_route_day d
               join kfg_st_route r on r.route_id = d.route_id
              where d.nap >= trunc(cast(systimestamp at time zone 'Europe/Budapest' as date)) - ]'
               || l_days
               || q'[
                and d.nap <  trunc(cast(systimestamp at time zone 'Europe/Budapest' as date))
              group by r.route_short_name
              order by avg(d.score), r.route_short_name
           ) as "routes"
      from dual
  ) as "data"
from dual]';
    end data_sql;

    function template_base64 return clob is

        l_file blob;
        l_clob clob;
        l_dest integer := 1;
        l_src  integer := 1;
        l_ctx  integer := dbms_lob.default_lang_ctx;
        l_warn integer;
    begin
        select
            file_content
        into l_file
        from
            apex_application_static_files
        where
                application_id = c_app_id
            and file_name = c_template;

        dbms_lob.createtemporary(l_clob, true);
        dbms_lob.converttoclob(l_clob,
                               l_file,
                               dbms_lob.lobmaxsize,
                               l_dest,
                               l_src,
                               nls_charset_id('AL32UTF8'),
                               l_ctx,
                               l_warn);

        return replace(
            replace(l_clob,
                    chr(13)),
            chr(10)
        );

    end template_base64;

    function aop_installed return boolean is
        l_valid pls_integer;
    begin
        select
            count(*)
        into l_valid
        from
            user_objects
        where
                object_name = 'AOP_API26_PKG'
            and object_type = 'PACKAGE BODY'
            and status = 'VALID';

        return l_valid = 1;
    end aop_installed;

    function config (
        p_key in varchar2
    ) return varchar2 is
        l_value kfg_config.value%type;
    begin
        select
            value
        into l_value
        from
            kfg_config
        where
            key = p_key;

        return l_value;
    exception
        when no_data_found then
            return null;
    end config;

    function api_key_configured return boolean is
    begin
        return config('AOP_API_KEY') is not null;
    end api_key_configured;

    function render (
        p_days        in pls_integer default 7,
        p_output_type in varchar2 default 'pdf'
    ) return blob is
        l_out      blob;
        l_filename varchar2(200) := 'kfg-weekly-report';
    begin
        if not aop_installed then
            raise_application_error(-20501, 'APEX Office Print is not installed (scripts/install_aop.sh)');
        end if;
        if not api_key_configured then
            raise_application_error(-20502, 'AOP_API_KEY is not set');
        end if;
    -- dynamic: no compile-time dependency on the third-party package
        execute immediate q'[
      begin
        :out := aop_api26_pkg.plsql_call_to_aop(
                  p_data_type       => aop_api26_pkg.c_source_type_sql,
                  p_data_source     => :data_sql,
                  p_template_type   => aop_api26_pkg.c_source_type_clob_base64,
                  p_template_source => :template,
                  p_output_type     => :output_type,
                  p_output_filename => :filename,
                  p_aop_url         => :url,
                  p_api_key         => :api_key,
                  p_app_id          => :app_id);
      end;]'
            using out l_out, in data_sql(p_days), in template_base64, in p_output_type, in out l_filename, in nvl(
                config('AOP_URL'),
                'https://api.apexofficeprint.com/'
            ), in config('AOP_API_KEY'), in c_app_id;

        return l_out;
    end render;

    function cached (
        p_days        in pls_integer default 7,
        p_output_type in varchar2 default 'pdf'
    ) return blob is
        l_out   blob;
        l_today date := bp_today;
    begin
        select
            content
        into l_out
        from
            kfg_report_cache
        where
                report_day = l_today
            and days = p_days
            and output_type = p_output_type;

        return l_out;
    exception
        when no_data_found then
            l_out := render(p_days, p_output_type);
            begin
                insert into kfg_report_cache (
                    report_day,
                    days,
                    output_type,
                    content
                ) values
                    ( l_today,
                      p_days,
                      p_output_type,
                      l_out );

            exception
                when dup_val_on_index then
                    null;   -- a parallel request was faster
            end;

            delete from kfg_report_cache
            where
                report_day < l_today - 30;

            commit;
            return l_out;
    end cached;

    procedure download (
        p_days in pls_integer default 7
    ) is
        l_pdf blob := cached(p_days, 'pdf');
    begin
        sys.htp.init;
        sys.owa_util.mime_header('application/pdf', false);
        sys.htp.p('Content-Length: ' || dbms_lob.getlength(l_pdf));
        sys.htp.p('Content-Disposition: attachment; filename="kfg-weekly-report-'
                  || to_char(bp_today, 'YYYY-MM-DD') || '.pdf"');

        sys.owa_util.http_header_close;
        sys.wpg_docload.download_file(l_pdf);
        apex_application.stop_apex_engine;
    end download;

end kfg_report;
/

