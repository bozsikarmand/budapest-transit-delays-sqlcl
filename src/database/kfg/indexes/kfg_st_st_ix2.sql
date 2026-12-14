create index kfg.kfg_st_st_ix2 on
    kfg.kfg_st_stop_time (
        stop_id
    );


-- sqlcl_snapshot {"hash":"f6b27409f1399973cfb64e8dbaa8fb8f85725fee","type":"INDEX","name":"KFG_ST_ST_IX2","schemaName":"KFG","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>KFG</SCHEMA>\n   <NAME>KFG_ST_ST_IX2</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>KFG</SCHEMA>\n         <NAME>KFG_ST_STOP_TIME</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>STOP_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      \n   </TABLE_INDEX>\n</INDEX>"}