alter table kfg.kfg_st_stop_time
    add
        foreign key ( trip_id )
            references kfg.kfg_st_trip ( trip_id )
        enable;


-- sqlcl_snapshot {"hash":"eb15e5a5621d3e1bcdcd0bad7caa380dbb8a4782","type":"REF_CONSTRAINT","name":"KFG_ST_STOP_TIME.KFG.KFG_ST_TRIP","schemaName":"KFG","sxml":""}