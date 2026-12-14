-- liquibase formatted sql
-- changeset KFG:1797265555841 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_rt_vp_ix3.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_rt_vp_ix3.sql:null:57127ed5c9135860ceacd55a19e048e1371cc111:create

create index kfg.kfg_rt_vp_ix3 on
    kfg.kfg_rt_vehicle_position (
        route_id,
        direction_id,
        observed_at
    );

