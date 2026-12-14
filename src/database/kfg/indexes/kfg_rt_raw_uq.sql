create unique index kfg.kfg_rt_raw_uq on
    kfg.kfg_rt_raw (
        case
            when ( (
                parse_status
            = 'NEW'
                or
                parse_status
            = 'OK' )
                   and
                   feed_timestamp
               is not null ) then
                    feed_type
        end,
        case
            when ( (
                parse_status
            = 'NEW'
                or
                parse_status
            = 'OK' )
                   and
                   feed_timestamp
               is not null ) then
                    feed_timestamp
        end,
        case
            when ( (
                    parse_status
                <> 'NEW'
                and
                parse_status
            <> 'OK' )
                   or
                   feed_timestamp
               is null ) then
                    raw_id
        end
    );


-- sqlcl_snapshot {"hash":"6c34cbd491998d17315db1b522f17f6d85db9c68","type":"INDEX","name":"KFG_RT_RAW_UQ","schemaName":"KFG","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>KFG</SCHEMA>\n   <NAME>KFG_RT_RAW_UQ</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>KFG</SCHEMA>\n         <NAME>KFG_RT_RAW</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <DEFAULT_EXPRESSION>CASE  WHEN ((\"PARSE_STATUS\"='NEW' OR \"PARSE_STATUS\"='OK') AND \"FEED_TIMESTAMP\" IS NOT NULL) THEN \"FEED_TYPE\" END </DEFAULT_EXPRESSION>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <DEFAULT_EXPRESSION>CASE  WHEN ((\"PARSE_STATUS\"='NEW' OR \"PARSE_STATUS\"='OK') AND \"FEED_TIMESTAMP\" IS NOT NULL) THEN \"FEED_TIMESTAMP\" END </DEFAULT_EXPRESSION>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <DEFAULT_EXPRESSION>CASE  WHEN ((\"PARSE_STATUS\"&#60;>'NEW' AND \"PARSE_STATUS\"&#60;>'OK') OR \"FEED_TIMESTAMP\" IS NULL) THEN \"RAW_ID\" END </DEFAULT_EXPRESSION>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      \n   </TABLE_INDEX>\n</INDEX>"}