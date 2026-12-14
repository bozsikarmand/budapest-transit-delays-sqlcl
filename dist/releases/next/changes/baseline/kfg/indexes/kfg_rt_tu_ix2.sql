-- liquibase formatted sql
-- changeset KFG:1797265555862 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_rt_tu_ix2.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_rt_tu_ix2.sql:null:3c64ec1ffd7a0e32c44b0cdfbd4f5f630c652b05:create

create index kfg.kfg_rt_tu_ix2 on
    kfg.kfg_rt_trip_update (
        route_id,
        observed_at
    );

