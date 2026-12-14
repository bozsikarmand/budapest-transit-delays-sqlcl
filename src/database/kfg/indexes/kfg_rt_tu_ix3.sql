create index kfg.kfg_rt_tu_ix3 on
    kfg.kfg_rt_trip_update (
        observed_at
    );


-- sqlcl_snapshot {"hash":"8bf87a7828281f3ab7553bfe07d34ccac7fdbffe","type":"INDEX","name":"KFG_RT_TU_IX3","schemaName":"KFG","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>KFG</SCHEMA>\n   <NAME>KFG_RT_TU_IX3</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>KFG</SCHEMA>\n         <NAME>KFG_RT_TRIP_UPDATE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>OBSERVED_AT</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      \n   </TABLE_INDEX>\n</INDEX>"}