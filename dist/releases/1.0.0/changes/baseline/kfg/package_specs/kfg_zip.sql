-- liquibase formatted sql
-- changeset KFG:1797265557334 stripComments:false  logicalFilePath:baseline/kfg/package_specs/kfg_zip.sql
-- sqlcl_snapshot src/database/kfg/package_specs/kfg_zip.sql:null:2410dad5147a125561d9a873a1203a43e3e8a9e7:create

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

