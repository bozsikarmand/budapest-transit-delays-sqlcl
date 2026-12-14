-- liquibase formatted sql
-- changeset KFG:1797265557572 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_st_stop.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_st_stop.sql:null:3b78574a1d2433ea3313156330b9138d57c0cd62:create

create table kfg.kfg_st_stop (
    stop_id   varchar2(64 byte),
    stop_name varchar2(200 byte),
    stop_lat  binary_double,
    stop_lon  binary_double
);

-- changeset KFG:1797265557703 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_st_stop.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_st_stop.sql:null:8ee511b679c53ca469f8ceb210c9afefba58e996:create

alter table kfg.kfg_st_stop add primary key ( stop_id )
    using index enable;

