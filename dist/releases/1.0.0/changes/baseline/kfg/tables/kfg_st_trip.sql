-- liquibase formatted sql
-- changeset KFG:1797265557561 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_st_trip.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_st_trip.sql:null:c0cafe3638cfa73ea87e243a64f4868a3fbf7557:create

create table kfg.kfg_st_trip (
    trip_id       varchar2(256 byte),
    route_id      varchar2(64 byte) not null enable,
    service_id    varchar2(64 byte) not null enable,
    trip_headsign varchar2(200 byte),
    direction_id  number(*, 0),
    shape_id      varchar2(64 byte)
);

-- changeset KFG:1797265557711 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_st_trip.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_st_trip.sql:null:3320f268eaabb48eda1f7d20a0ec1b21971b5aa6:create

alter table kfg.kfg_st_trip add primary key ( trip_id )
    using index enable;

