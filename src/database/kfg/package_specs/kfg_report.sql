create or replace package kfg.kfg_report as
  -- Weekly delay report rendered by APEX Office Print (AOP).
  -- AOP is optional and third-party (scripts/install_aop.sh): this package
  -- calls it with dynamic SQL, so it compiles and the app runs without it.

    c_template constant varchar2(100) := 'templates/kfg-weekly-report.docx';
    c_app_id constant number := 103;

  -- AOP data source (AOP's SQL format: filename + nested cursors)
    function data_sql (
        p_days in pls_integer default 7
    ) return clob;

  -- AOP PL/SQL API installed and valid in this schema
    function aop_installed return boolean;

  -- AOP_API_KEY set in kfg_config
    function api_key_configured return boolean;

  -- Calls AOP; needs an APEX session of app 103 (the template is its static file)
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


-- sqlcl_snapshot {"hash":"57d58b296b9250419d52605492b77e0e787cb1a2","type":"PACKAGE_SPEC","name":"KFG_REPORT","schemaName":"KFG","sxml":""}