-- liquibase formatted sql
-- changeset KFG:1797265555635 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_rt_raw_uq.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_rt_raw_uq.sql:null:6c34cbd491998d17315db1b522f17f6d85db9c68:create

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

