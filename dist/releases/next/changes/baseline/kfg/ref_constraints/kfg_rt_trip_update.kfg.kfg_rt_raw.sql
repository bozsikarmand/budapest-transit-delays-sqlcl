-- liquibase formatted sql
-- changeset KFG:1797265557307 stripComments:false  logicalFilePath:baseline/kfg/ref_constraints/kfg_rt_trip_update.kfg.kfg_rt_raw.sql
-- sqlcl_snapshot src/database/kfg/ref_constraints/kfg_rt_trip_update.kfg.kfg_rt_raw.sql:null:a75a977f48e4b54aadc5f4f393d500ad37ac9b78:create

alter table kfg.kfg_rt_trip_update
    add
        foreign key ( raw_id )
            references kfg.kfg_rt_raw ( raw_id )
        enable;

