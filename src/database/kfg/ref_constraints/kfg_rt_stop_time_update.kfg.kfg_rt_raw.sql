alter table kfg.kfg_rt_stop_time_update
    add
        foreign key ( raw_id )
            references kfg.kfg_rt_raw ( raw_id )
        enable;


-- sqlcl_snapshot {"hash":"8be521f1a98b26526612abd2c94f15998f10e461","type":"REF_CONSTRAINT","name":"KFG_RT_STOP_TIME_UPDATE.KFG.KFG_RT_RAW","schemaName":"KFG","sxml":""}