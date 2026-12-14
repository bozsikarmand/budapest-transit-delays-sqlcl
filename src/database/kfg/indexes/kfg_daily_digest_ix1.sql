create index kfg.kfg_daily_digest_ix1 on
    kfg.kfg_daily_digest (
        nap
    desc );


-- sqlcl_snapshot {"hash":"b3af56d9a39c11c6e4954c40f073ec3ada137d9c","type":"INDEX","name":"KFG_DAILY_DIGEST_IX1","schemaName":"KFG","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>KFG</SCHEMA>\n   <NAME>KFG_DAILY_DIGEST_IX1</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>KFG</SCHEMA>\n         <NAME>KFG_DAILY_DIGEST</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <DEFAULT_EXPRESSION>\"NAP\"</DEFAULT_EXPRESSION>\n            <DESC></DESC>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      \n   </TABLE_INDEX>\n</INDEX>"}