create index kfg.kfg_rt_ae_ix2 on
    kfg.kfg_rt_alert_entity (
        alert_row_id
    );


-- sqlcl_snapshot {"hash":"4e82b0aff9032bd82bedcca1788bd08c8511c66d","type":"INDEX","name":"KFG_RT_AE_IX2","schemaName":"KFG","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>KFG</SCHEMA>\n   <NAME>KFG_RT_AE_IX2</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>KFG</SCHEMA>\n         <NAME>KFG_RT_ALERT_ENTITY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ALERT_ROW_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      \n   </TABLE_INDEX>\n</INDEX>"}