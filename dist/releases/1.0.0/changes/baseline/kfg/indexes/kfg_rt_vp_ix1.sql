-- liquibase formatted sql
-- changeset KFG:1797265555851 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_rt_vp_ix1.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_rt_vp_ix1.sql:null:4df83325869931c94f0f78ca58c6064d31ddf271:create

create index kfg.kfg_rt_vp_ix1 on
    kfg.kfg_rt_vehicle_position (
        vehicle_id,
        observed_at
    );

