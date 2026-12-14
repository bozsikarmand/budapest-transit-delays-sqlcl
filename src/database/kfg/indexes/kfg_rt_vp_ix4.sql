create index kfg.kfg_rt_vp_ix4 on
    kfg.kfg_rt_vehicle_position (
        observed_at
    );


-- sqlcl_snapshot {"hash":"d58e61bc45f6bcc8b7f5bbfd66ee79efee8eea0a","type":"INDEX","name":"KFG_RT_VP_IX4","schemaName":"KFG","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>KFG</SCHEMA>\n   <NAME>KFG_RT_VP_IX4</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>KFG</SCHEMA>\n         <NAME>KFG_RT_VEHICLE_POSITION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>OBSERVED_AT</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      \n   </TABLE_INDEX>\n</INDEX>"}