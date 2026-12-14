alter table kfg.kfg_st_stop_time
    add
        foreign key ( stop_id )
            references kfg.kfg_st_stop ( stop_id )
        enable;


-- sqlcl_snapshot {"hash":"9b890296638425951d96ce23c9cd5fb627df0473","type":"REF_CONSTRAINT","name":"KFG_ST_STOP_TIME.KFG.KFG_ST_STOP","schemaName":"KFG","sxml":""}