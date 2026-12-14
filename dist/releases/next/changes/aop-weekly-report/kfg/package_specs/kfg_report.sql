-- liquibase formatted sql
-- changeset KFG:1797268362970 stripComments:false  logicalFilePath:aop-weekly-report/kfg/package_specs/kfg_report.sql
-- sqlcl_snapshot src/database/kfg/package_specs/kfg_report.sql:null:b44e2d13b7751878a85dd714ca0e1b3fe109fc7f:create

create or replace package kfg.kfg_report as
  -- Weekly delay report rendered by APEX Office Print (AOP).
  -- AOP is optional and third-party (scripts/install_aop.sh): this package
  -- calls it with dynamic SQL, so it compiles and the app runs without it.

    c_template constant varchar2(100) := 'templates/kfg-weekly-report.docx.b64';
    c_app_id constant number := 103;

  -- AOP data source (AOP's SQL format: filename + nested cursors)
    function data_sql (
        p_days in pls_integer default 7
    ) return clob;

  -- The Word template: a base64 text static file of app 103, newlines removed
    function template_base64 return clob;

  -- AOP PL/SQL API installed and valid in this schema
    function aop_installed return boolean;

  -- AOP_API_KEY set in kfg_config
    function api_key_configured return boolean;

  -- Calls AOP
    function render (
        p_days        in pls_integer default 7,
        p_output_type in varchar2 default 'pdf'
    ) return blob;

  -- Today's report from the cache, rendered on the first request of the day
    function cached (
        p_days        in pls_integer default 7,
        p_output_type in varchar2 default 'pdf'
    ) return blob;

  -- Sends the PDF to the browser and stops the APEX engine (page process)
    procedure download (
        p_days in pls_integer default 7
    );

end kfg_report;
/

