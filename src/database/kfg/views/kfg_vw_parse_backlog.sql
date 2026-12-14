create or replace force editionable view kfg.kfg_vw_parse_backlog (
    raw_id,
    feed_type,
    fetched_at,
    parse_status,
    error_msg
) as
    select
        raw_id,
        feed_type,
        fetched_at,
        parse_status,
        error_msg
    from
        kfg_rt_raw
    where
        parse_status in ( 'NEW', 'ERROR' )
    order by
        raw_id;


-- sqlcl_snapshot {"hash":"fe7887da9748bcae500dae4b22a0736fe31a8157","type":"VIEW","name":"KFG_VW_PARSE_BACKLOG","schemaName":"KFG","sxml":""}