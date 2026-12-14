create index kfg.kfg_rt_stu_ix3 on
    kfg.kfg_rt_stop_time_update (
        observed_at
    );


-- sqlcl_snapshot {"hash":"ebf6ec930563377404b9ee950284dbe8af37997c","type":"INDEX","name":"KFG_RT_STU_IX3","schemaName":"KFG","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>KFG</SCHEMA>\n   <NAME>KFG_RT_STU_IX3</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>KFG</SCHEMA>\n         <NAME>KFG_RT_STOP_TIME_UPDATE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>OBSERVED_AT</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      \n   </TABLE_INDEX>\n</INDEX>"}