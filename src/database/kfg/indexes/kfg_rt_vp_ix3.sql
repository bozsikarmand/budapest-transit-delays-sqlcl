create index kfg.kfg_rt_vp_ix3 on
    kfg.kfg_rt_vehicle_position (
        route_id,
        direction_id,
        observed_at
    );


-- sqlcl_snapshot {"hash":"57127ed5c9135860ceacd55a19e048e1371cc111","type":"INDEX","name":"KFG_RT_VP_IX3","schemaName":"KFG","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>KFG</SCHEMA>\n   <NAME>KFG_RT_VP_IX3</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>KFG</SCHEMA>\n         <NAME>KFG_RT_VEHICLE_POSITION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ROUTE_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>DIRECTION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>OBSERVED_AT</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      \n   </TABLE_INDEX>\n</INDEX>"}