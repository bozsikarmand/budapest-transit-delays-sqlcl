-- liquibase formatted sql
-- changeset KFG:1797265557340 stripComments:false  logicalFilePath:baseline/kfg/package_specs/kfg_parse.sql
-- sqlcl_snapshot src/database/kfg/package_specs/kfg_parse.sql:null:5872b16082627738b9b9dce68342f7b88ee7ca5f:create

create or replace package kfg.kfg_parse as

  -- Feldolgozasra varo sorok feldolgozasa (RT feedek + GTFS_ZIP)
    procedure parse_pending (
        p_limit in integer default 100
    );

  -- Egy konkret nyers sor feldolgozasa
    procedure parse_one (
        p_raw_id in integer
    );

  -- Hibas parse ujraprobalsa: visszaallitja NEW-ra (csak ERROR soron ertelmes)
    procedure reparse (
        p_raw_id in integer
    );

end kfg_parse;
/

