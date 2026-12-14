-- liquibase formatted sql
-- changeset KFG:1797265557303 stripComments:false  logicalFilePath:baseline/kfg/ref_constraints/kfg_rt_vehicle_position.kfg.kfg_rt_raw.sql
-- sqlcl_snapshot src/database/kfg/ref_constraints/kfg_rt_vehicle_position.kfg.kfg_rt_raw.sql:null:17c739c62fb6f5faaacc4e0ea263382d7ec356c8:create

alter table kfg.kfg_rt_vehicle_position
    add
        foreign key ( raw_id )
            references kfg.kfg_rt_raw ( raw_id )
        enable;

