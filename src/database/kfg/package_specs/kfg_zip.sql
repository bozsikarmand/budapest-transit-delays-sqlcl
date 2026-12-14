create or replace package kfg.kfg_zip as

  -- A zipben levo fajlnevek (mappak nelkul)
    function file_list (
        p_zip in blob
    ) return kfg_varchar_list;

  -- Egy adott fajl kicsomagolasa; kivetelt dob, ha nincs meg
    function extract_file (
        p_zip       in blob,
        p_file_name in varchar2
    ) return blob;

end kfg_zip;
/


-- sqlcl_snapshot {"hash":"2410dad5147a125561d9a873a1203a43e3e8a9e7","type":"PACKAGE_SPEC","name":"KFG_ZIP","schemaName":"KFG","sxml":""}