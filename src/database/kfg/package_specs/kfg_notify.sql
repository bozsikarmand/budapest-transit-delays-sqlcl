create or replace package kfg.kfg_notify as

  -- Ertesites kuldese. Hiba eseten kivetelt dob - a hivo donti el, hogy kezeli.
    procedure send (
        p_title   in varchar2,
        p_message in varchar2
    );

  -- Konfiguralt tema olvasasa (alapertelmezett: kesesfigyelo)
    function topic return varchar2;

end kfg_notify;
/


-- sqlcl_snapshot {"hash":"82bf5f843a1944a0c93e182ae371c9a2d5ec0940","type":"PACKAGE_SPEC","name":"KFG_NOTIFY","schemaName":"KFG","sxml":""}