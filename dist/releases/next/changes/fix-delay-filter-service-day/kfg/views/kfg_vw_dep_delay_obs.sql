-- liquibase formatted sql
-- changeset KFG:1797630307372 stripComments:false  logicalFilePath:fix-delay-filter-service-day/kfg/views/kfg_vw_dep_delay_obs.sql
-- sqlcl_snapshot src/database/kfg/views/kfg_vw_dep_delay_obs.sql:d671c152e7aa10b1ce0571604580e16636ae7717:026f1a54868358d360ea85288d73b003127d327e:alter

create or replace force editionable view kfg.kfg_vw_dep_delay_obs (
    stu_id,
    trip_id,
    route_id,
    direction_id,
    vehicle_id,
    stop_id,
    stop_sequence,
    becsult_indulas_epoch,
    menetrendi_indulas_epoch,
    keses_mp,
    departure_delay,
    departure_uncertainty,
    schedule_relationship,
    keses_forrasa,
    observed_at,
    nap,
    ora
) as
    select
        stu_id,
        trip_id,
        route_id,
        direction_id,
        vehicle_id,
        stop_id,
        stop_sequence,
        becsult_indulas_epoch,
        menetrendi_indulas_epoch,
        keses_mp,
        departure_delay,
        departure_uncertainty,
        schedule_relationship,
        keses_forrasa,
        observed_at,
        nap,
        ora
    from
        (
            select
                s.stu_id,
                s.trip_id,
                t.route_id,
                t.direction_id,
                t.vehicle_id,
                s.stop_id,
                s.stop_sequence,
                s.departure_time                                                                  as becsult_indulas_epoch,
                coalesce(s.sched_departure_time,
                         case
                             when m.static_trip_id is not null
                                  and st2.departure_secs is not null then
                                 round((cast(sys_extract_utc(from_tz(to_timestamp(t.trip_start_date, 'YYYYMMDD') + interval '12' hour
                                 , 'Europe/Budapest')) as date) - date '1970-01-01') * 86400) - 43200 + st2.departure_secs
                         end
                )                                                                                 as menetrendi_indulas_epoch,
                ( s.departure_time - coalesce(s.sched_departure_time,
                                              case
                                                  when m.static_trip_id is not null
                                                       and st2.departure_secs is not null then
                                                                 round((cast(sys_extract_utc(from_tz(to_timestamp(t.trip_start_date, 'YYYYMMDD'
                                                                 ) + interval '12' hour, 'Europe/Budapest')) as date) - date '1970-01-01'
                                                                 ) * 86400) - 43200 + st2.departure_secs
                                              end
                ) )                                                                               as keses_mp,
                s.departure_delay,
                s.departure_uncertainty,
                s.schedule_relationship,
                case
                    when s.sched_departure_time is not null then
                        'realcity_ext'
                    when m.static_trip_id is not null then
                        'static_gtfs'
                end                                                                               as keses_forrasa,
                s.observed_at,
                trunc(cast(from_tz(s.observed_at, 'UTC') at time zone 'Europe/Budapest' as date)) as nap,
                to_number(to_char(from_tz(s.observed_at, 'UTC') at time zone 'Europe/Budapest',
                                  'hh24'))                                                                          as ora
            from
                     kfg_rt_stop_time_update s
                join kfg_rt_trip_update t on t.raw_id = s.raw_id
                                             and t.trip_id = s.trip_id
                left join kfg_trip_map       m on m.rt_trip_id = s.trip_id
                left join kfg_st_stop_time   st2 on st2.trip_id = m.static_trip_id
                                                  and st2.stop_sequence = s.stop_sequence
            where
                s.departure_time is not null
                and ( s.schedule_relationship is null
                      or s.schedule_relationship = 0 )
        )
    where
        keses_mp is null
        or keses_mp between - 300 and 10800;

