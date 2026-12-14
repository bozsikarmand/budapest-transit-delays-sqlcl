-- liquibase formatted sql
-- changeset KFG:1797265557981 stripComments:false  logicalFilePath:baseline/kfg/views/kfg_vw_quality_hourly.sql
-- sqlcl_snapshot src/database/kfg/views/kfg_vw_quality_hourly.sql:null:c4e1d83e55cc0fc024e55f615530df3d4f8312ae:create

create or replace force editionable view kfg.kfg_vw_quality_hourly (
    ora,
    ora_budapest,
    feed_type,
    lekerdezesek,
    sikeresek,
    hibasak,
    percek_lefedve,
    atlag_meret_b,
    elso_fetch,
    utolso_fetch
) as
    select
        trunc(r.fetched_at, 'hh24')               as ora,
        to_char(from_tz(cast(trunc(r.fetched_at, 'hh24') as timestamp),
                        'UTC') at time zone 'Europe/Budapest',
                'yyyy-mm-dd hh24:mi')             as ora_budapest,
        r.feed_type,
        count(*)                                  as lekerdezesek,
        sum(
            case
                when r.http_status = 200 then
                    1
                else
                    0
            end
        )                                         as sikeresek,
        sum(
            case
                when r.http_status = 200 then
                    0
                else
                    1
            end
        )                                         as hibasak,
        count(distinct trunc(r.fetched_at, 'mi')) as percek_lefedve,
        round(avg(
            case
                when r.payload_bytes > 0 then
                    r.payload_bytes
            end
        ))                                        as atlag_meret_b,
        min(r.fetched_at)                         as elso_fetch,
        max(r.fetched_at)                         as utolso_fetch
    from
        kfg_rt_raw r
    where
        r.feed_type <> 'GTFS_ZIP'
    group by
        trunc(r.fetched_at, 'hh24'),
        r.feed_type;

