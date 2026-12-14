alter table kfg.kfg_rt_trip_update
    add
        foreign key ( raw_id )
            references kfg.kfg_rt_raw ( raw_id )
        enable;


-- sqlcl_snapshot {"hash":"a75a977f48e4b54aadc5f4f393d500ad37ac9b78","type":"REF_CONSTRAINT","name":"KFG_RT_TRIP_UPDATE.KFG.KFG_RT_RAW","schemaName":"KFG","sxml":""}