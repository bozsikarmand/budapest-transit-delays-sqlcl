create index kfg.kfg_rt_raw_ix1 on
    kfg.kfg_rt_raw (
        parse_status,
        feed_type,
        raw_id
    );


-- sqlcl_snapshot {"hash":"390b3dbd0697d70c5e4620b9c9afd6f987132bcb","type":"INDEX","name":"KFG_RT_RAW_IX1","schemaName":"KFG","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>KFG</SCHEMA>\n   <NAME>KFG_RT_RAW_IX1</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>KFG</SCHEMA>\n         <NAME>KFG_RT_RAW</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PARSE_STATUS</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>FEED_TYPE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>RAW_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      \n   </TABLE_INDEX>\n</INDEX>"}