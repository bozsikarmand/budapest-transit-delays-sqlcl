-- liquibase formatted sql
-- changeset KFG:1797265557696 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_weather_hour.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_weather_hour.sql:null:e96adb4d2f62259c2a22efeebeb2a7b6e23d943d:create

create table kfg.kfg_weather_hour (
    nap       date not null enable,
    ora       number(*, 0) not null enable,
    precip_mm number,
    temp_c    number
);

-- changeset KFG:1797265557745 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_weather_hour.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_weather_hour.sql:null:d86b3223ea47dc421d0fe672c65731a37e322eac:create

alter table kfg.kfg_weather_hour
    add constraint kfg_weather_hour_pk primary key ( nap,
                                                     ora )
        using index enable;

