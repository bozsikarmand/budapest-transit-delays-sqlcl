alter table kfg.kfg_st_trip
    add
        foreign key ( route_id )
            references kfg.kfg_st_route ( route_id )
        enable;


-- sqlcl_snapshot {"hash":"56fc7f3de87e391509457186044c0730c93205e1","type":"REF_CONSTRAINT","name":"KFG_ST_TRIP.KFG.KFG_ST_ROUTE","schemaName":"KFG","sxml":""}