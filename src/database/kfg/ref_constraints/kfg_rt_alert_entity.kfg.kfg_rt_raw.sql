alter table kfg.kfg_rt_alert_entity
    add
        foreign key ( raw_id )
            references kfg.kfg_rt_raw ( raw_id )
        enable;


-- sqlcl_snapshot {"hash":"a0ccb55b5155c307f979657d479bf0b0ae5ff917","type":"REF_CONSTRAINT","name":"KFG_RT_ALERT_ENTITY.KFG.KFG_RT_RAW","schemaName":"KFG","sxml":""}