create or replace package kfg.kfg_conf as

  -- Alapertek beallitasa / felulirasa
    procedure set_value (
        p_key   in varchar2,
        p_value in varchar2
    );

  -- API kulcs beallitasa (titokkent tarolva)
    procedure set_api_key (
        p_key in varchar2
    );

  -- Lekerdezes; hibat dob, ha a kulcs nincs beallitva
    function get_value (
        p_key in varchar2
    ) return varchar2;

    function get_api_key return varchar2;

  -- Feed-tipus -> alap URL (kulcs nelkul!)
    function feed_url (
        p_feed_type in varchar2
    ) return varchar2;

  -- Ellenorzes: van-e beallitva API kulcs (a scheduler csendben visszater,
  -- ha meg nincs kulcs, hogy a job log ne teljen hibaaradattal)
    function api_key_configured return boolean;

end kfg_conf;
/


-- sqlcl_snapshot {"hash":"2cf4a663cb0fa905e76f9040acbd74f6902a0d44","type":"PACKAGE_SPEC","name":"KFG_CONF","schemaName":"KFG","sxml":""}