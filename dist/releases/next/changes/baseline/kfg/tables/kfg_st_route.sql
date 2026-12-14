-- liquibase formatted sql
-- changeset KFG:1797265557576 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_st_route.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_st_route.sql:null:3f1e10ad46a33fe4f5b25696705e98ce6c23c5b2:create

create table kfg.kfg_st_route (
    route_id         varchar2(64 byte),
    agency_id        varchar2(64 byte),
    route_short_name varchar2(16 byte),
    route_long_name  varchar2(200 byte),
    route_type       number(*, 0)
);

-- changeset KFG:1797265557700 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_st_route.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_st_route.sql:null:d59cce11151fa210e6b007cf331e5ae7505eeca3:create

alter table kfg.kfg_st_route add primary key ( route_id )
    using index enable;

