-- liquibase formatted sql
-- changeset KFG:1797265557932 stripComments:false  logicalFilePath:baseline/kfg/views/kfg_vw_uptime.sql
-- sqlcl_snapshot src/database/kfg/views/kfg_vw_uptime.sql:null:8907654a1234f005c0ec24866f10ed4fa9cb3978:create

create or replace force editionable view kfg.kfg_vw_uptime (
    run_start,
    eltelt,
    kezdet,
    osszes_eltelt,
    nap,
    ora,
    perc,
    masodperc,
    ezredmasodperc,
    szoveg,
    osszes_nap,
    osszes_ora,
    osszes_perc,
    osszes_szoveg,
    kezdet_szoveg
) as
    with s as (
        select
            r.fetched_at,
            r.fetched_at - lag(r.fetched_at)
                           over(
                order by
                    r.fetched_at
                           ) as res
        from
            kfg_rt_raw r
        where
                r.http_status = 200
            and r.feed_type in ( 'TRIP_UPDATES', 'VEHICLE_POSITIONS' )
    ), run as (
        select
            max(
                case
                    when res > interval '5' minute then
                        fetched_at
                end
            )               as run_start,
            min(fetched_at) as elso_egyaltalan
        from
            s
    ),
-- a gyujtes kezdete: a legkorabbi oras aggregatum napja (permanent, a
-- retencio nem torli); friss telepitesnel meg nincs aggregatum - akkor
-- az elso nyers fetch az anchor. A retencio a nyers sorokat torli/uresiti,
-- ezert az MIN(fetched_at) onmagaban nem lenne stabil anchor.
     a as (
        select
            coalesce((
                select
                    cast(min(nap) as timestamp)
                from
                    kfg_agg_route_hour
            ),
                     (
                select
                    min(fetched_at)
                from
                    kfg_rt_raw
            )) as kezdet
        from
            dual
    ), e as (
        select
            coalesce(run_start, elso_egyaltalan)                                                    as run_start,
            cast(sys_extract_utc(systimestamp) as timestamp) - coalesce(run_start, elso_egyaltalan) as eltelt,
            a.kezdet,
            cast(sys_extract_utc(systimestamp) as timestamp) - a.kezdet                             as osszes_eltelt
        from
            run,
            a
    )
    select
        run_start,
        eltelt,
        kezdet,
        osszes_eltelt,
        extract(day from eltelt)                                                         as nap,
        extract(hour from eltelt)                                                        as ora,
        extract(minute from eltelt)                                                      as perc,
        trunc(extract(second from eltelt))                                               as masodperc,
        round((extract(second from eltelt) - trunc(extract(second from eltelt))) * 1000) as ezredmasodperc,
        extract(day from eltelt)
        || ' nap '
        || extract(hour from eltelt)
        || ' óra '
        || extract(minute from eltelt)
        || ' perc '
        || trunc(extract(second from eltelt))
        || ' mp '
        || round((extract(second from eltelt) - trunc(extract(second from eltelt))) * 1000)
        || ' ezredmp'                                                                    as szoveg,
       -- teljes, lyukakat is beleszamito gyujtesi ido a legelso adattol
        extract(day from osszes_eltelt)                                                  as osszes_nap,
        extract(hour from osszes_eltelt)                                                 as osszes_ora,
        extract(minute from osszes_eltelt)                                               as osszes_perc,
        extract(day from osszes_eltelt)
        || ' nap '
        || extract(hour from osszes_eltelt)
        || ' óra '
        || extract(minute from osszes_eltelt)
        || ' perc'                                                                       as osszes_szoveg,
        to_char(kezdet, 'YYYY-MM-DD')                                                    as kezdet_szoveg
    from
        e;

