-- liquibase formatted sql
-- changeset KFG:1797265557962 stripComments:false  logicalFilePath:baseline/kfg/views/kfg_vw_quality_obs_hourly.sql
-- sqlcl_snapshot src/database/kfg/views/kfg_vw_quality_obs_hourly.sql:null:b1120770702c6bfe7c630fe8ecfdb3bd6152d63d:create

create or replace force editionable view kfg.kfg_vw_quality_obs_hourly (
    ora,
    ora_budapest,
    mi,
    db
) as
    select
        ora,
        ora_budapest,
        mi,
        db
    from
        (
            select
                trunc(observed_at, 'hh24')    as ora,
                to_char(from_tz(cast(trunc(observed_at, 'hh24') as timestamp),
                                'UTC') at time zone 'Europe/Budapest',
                        'yyyy-mm-dd hh24:mi') as ora_budapest,
                'JARMU'                       as mi,
                count(distinct vehicle_id)    as db
            from
                kfg_rt_vehicle_position
            group by
                trunc(observed_at, 'hh24')
            union all
            select
                trunc(observed_at, 'hh24'),
                to_char(from_tz(cast(trunc(observed_at, 'hh24') as timestamp),
                                'UTC') at time zone 'Europe/Budapest',
                        'yyyy-mm-dd hh24:mi'),
                'JARAT',
                count(distinct trip_id)
            from
                kfg_rt_trip_update
            group by
                trunc(observed_at, 'hh24')
            union all
            select
                trunc(observed_at, 'hh24'),
                to_char(from_tz(cast(trunc(observed_at, 'hh24') as timestamp),
                                'UTC') at time zone 'Europe/Budapest',
                        'yyyy-mm-dd hh24:mi'),
                'TU_SOR',
                count(*)
            from
                kfg_rt_trip_update
            group by
                trunc(observed_at, 'hh24')
        );

