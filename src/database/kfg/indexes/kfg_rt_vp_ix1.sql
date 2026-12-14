create index kfg.kfg_rt_vp_ix1 on
    kfg.kfg_rt_vehicle_position (
        vehicle_id,
        observed_at
    );


-- sqlcl_snapshot {"hash":"4df83325869931c94f0f78ca58c6064d31ddf271","type":"INDEX","name":"KFG_RT_VP_IX1","schemaName":"KFG","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>KFG</SCHEMA>\n   <NAME>KFG_RT_VP_IX1</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>KFG</SCHEMA>\n         <NAME>KFG_RT_VEHICLE_POSITION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>VEHICLE_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>OBSERVED_AT</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      \n   </TABLE_INDEX>\n</INDEX>"}