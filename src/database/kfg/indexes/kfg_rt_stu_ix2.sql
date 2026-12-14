create index kfg.kfg_rt_stu_ix2 on
    kfg.kfg_rt_stop_time_update (
        trip_id,
        stop_sequence,
        observed_at
    );


-- sqlcl_snapshot {"hash":"60a2a60d0810e811cd58e518c4ea17642caebd38","type":"INDEX","name":"KFG_RT_STU_IX2","schemaName":"KFG","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>KFG</SCHEMA>\n   <NAME>KFG_RT_STU_IX2</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>KFG</SCHEMA>\n         <NAME>KFG_RT_STOP_TIME_UPDATE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>TRIP_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>STOP_SEQUENCE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>OBSERVED_AT</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      \n   </TABLE_INDEX>\n</INDEX>"}