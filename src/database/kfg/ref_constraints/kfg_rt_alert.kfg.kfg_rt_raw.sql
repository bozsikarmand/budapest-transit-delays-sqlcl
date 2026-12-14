alter table kfg.kfg_rt_alert
    add
        foreign key ( raw_id )
            references kfg.kfg_rt_raw ( raw_id )
        enable;


-- sqlcl_snapshot {"hash":"cea749a17ddc3e215524f8dbf54984099c554abe","type":"REF_CONSTRAINT","name":"KFG_RT_ALERT.KFG.KFG_RT_RAW","schemaName":"KFG","sxml":""}