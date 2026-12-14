-- liquibase formatted sql
-- changeset KFG:1797265557554 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_trip_map.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_trip_map.sql:null:199fdca6cbd87d1984362cda6f9ed047b020af7d:create

create table kfg.kfg_trip_map (
    rt_trip_id     varchar2(256 byte),
    route_id       varchar2(64 byte) not null enable,
    static_trip_id varchar2(256 byte),
    mapped_at      timestamp(6) not null enable
);

-- changeset KFG:1797265557715 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_trip_map.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_trip_map.sql:null:a377771cc7dd6b21d3fa70a99116f00c0ca148fe:create

alter table kfg.kfg_trip_map add primary key ( rt_trip_id )
    using index enable;

