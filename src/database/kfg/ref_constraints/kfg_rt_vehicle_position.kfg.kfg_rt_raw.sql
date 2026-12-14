alter table kfg.kfg_rt_vehicle_position
    add
        foreign key ( raw_id )
            references kfg.kfg_rt_raw ( raw_id )
        enable;


-- sqlcl_snapshot {"hash":"17c739c62fb6f5faaacc4e0ea263382d7ec356c8","type":"REF_CONSTRAINT","name":"KFG_RT_VEHICLE_POSITION.KFG.KFG_RT_RAW","schemaName":"KFG","sxml":""}