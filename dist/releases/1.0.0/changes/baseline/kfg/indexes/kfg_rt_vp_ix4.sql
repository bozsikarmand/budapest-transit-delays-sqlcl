-- liquibase formatted sql
-- changeset KFG:1797265555833 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_rt_vp_ix4.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_rt_vp_ix4.sql:null:d58e61bc45f6bcc8b7f5bbfd66ee79efee8eea0a:create

create index kfg.kfg_rt_vp_ix4 on
    kfg.kfg_rt_vehicle_position (
        observed_at
    );

