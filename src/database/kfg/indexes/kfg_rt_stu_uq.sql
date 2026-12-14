create unique index kfg.kfg_rt_stu_uq on
    kfg.kfg_rt_stop_time_update (
        raw_id,
        trip_id,
    coalesce(stop_sequence,(-1)),
    coalesce(stop_id, '~') );


-- sqlcl_snapshot {"hash":"40fd426da396b0d72846f79d89bb4c7d9757d4f9","type":"INDEX","name":"KFG_RT_STU_UQ","schemaName":"KFG","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>KFG</SCHEMA>\n   <NAME>KFG_RT_STU_UQ</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>KFG</SCHEMA>\n         <NAME>KFG_RT_STOP_TIME_UPDATE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RAW_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>TRIP_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <DEFAULT_EXPRESSION>COALESCE(\"STOP_SEQUENCE\",(-1))</DEFAULT_EXPRESSION>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <DEFAULT_EXPRESSION>COALESCE(\"STOP_ID\",'~')</DEFAULT_EXPRESSION>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      \n   </TABLE_INDEX>\n</INDEX>"}