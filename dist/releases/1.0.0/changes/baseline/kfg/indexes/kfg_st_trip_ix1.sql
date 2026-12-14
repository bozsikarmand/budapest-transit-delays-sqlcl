-- liquibase formatted sql
-- changeset KFG:1797265555823 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_st_trip_ix1.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_st_trip_ix1.sql:null:68f0c20fa56a3540c6980a92867f458552635656:create

create index kfg.kfg_st_trip_ix1 on
    kfg.kfg_st_trip (
        route_id,
        service_id
    );

