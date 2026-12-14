-- liquibase formatted sql
-- changeset KFG:1797265557941 stripComments:false  logicalFilePath:baseline/kfg/views/kfg_vw_scheduled_trips.sql
-- sqlcl_snapshot src/database/kfg/views/kfg_vw_scheduled_trips.sql:null:b616439100a05463331cb35bdb635df335b8889c:create

create or replace force editionable view kfg.kfg_vw_scheduled_trips (
    route_id,
    route_short_name,
    route_type,
    trip_id,
    direction_id,
    service_id
) as
    select
        r.route_id,
        r.route_short_name,
        r.route_type,
        t.trip_id,
        t.direction_id,
        t.service_id
    from
             kfg_st_trip t
        join kfg_st_route     r on r.route_id = t.route_id
        join kfg_chosen_route c on c.route_id = t.route_id;

