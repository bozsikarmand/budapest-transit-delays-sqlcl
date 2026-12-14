create index kfg.kfg_rt_raw_ix2 on
    kfg.kfg_rt_raw (
        feed_type,
        fetched_at
    );


-- sqlcl_snapshot {"hash":"a1646722e8c243860d4b8ad0f07b38d323457ad8","type":"INDEX","name":"KFG_RT_RAW_IX2","schemaName":"KFG","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>KFG</SCHEMA>\n   <NAME>KFG_RT_RAW_IX2</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>KFG</SCHEMA>\n         <NAME>KFG_RT_RAW</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>FEED_TYPE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>FETCHED_AT</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      \n   </TABLE_INDEX>\n</INDEX>"}