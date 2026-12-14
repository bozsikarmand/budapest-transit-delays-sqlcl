-- liquibase formatted sql
-- changeset KFG:1797265555847 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_rt_vp_ix2.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_rt_vp_ix2.sql:null:0215ba25d9432ee3b2364ba93295f8dbbcdc5564:create

create index kfg.kfg_rt_vp_ix2 on
    kfg.kfg_rt_vehicle_position (
        trip_id,
        observed_at
    );

