-- liquibase formatted sql
-- changeset KFG:1797265557366 stripComments:false  logicalFilePath:baseline/kfg/package_specs/kfg_gtfs_static.sql
-- sqlcl_snapshot src/database/kfg/package_specs/kfg_gtfs_static.sql:null:11f455c6a37362f10d93fc7c9f6187c3c2d6a36a:create

create or replace package kfg.kfg_gtfs_static as

  -- Egy GTFS_ZIP nyers sor feldolgozasa: kicsomagol, betolt, chosen route
  -- feloldas, raw sor lezarasa. Kivetelt dob serult zip eseten (a hivo, a
  -- parser allitja ERROR-ra a sort).
    procedure load_from_raw (
        p_raw_id in integer
    );

  -- GTFS "HH:MM:SS" -> masodperc a szolgaltatasi nap 0:00-jatol.
  -- Lehet > 24 ora (pl. "25:30:00" -> 91800); hibas formatum eseten null.
    function gtfs_time_to_secs (
        p_time in varchar2
    ) return integer;

  -- Szam parse tizedesponttal, NLS-tol fuggetlenul (kulső SQL-bol is hivhato)
    function to_bd (
        p_val in varchar2
    ) return binary_double;

end kfg_gtfs_static;
/

