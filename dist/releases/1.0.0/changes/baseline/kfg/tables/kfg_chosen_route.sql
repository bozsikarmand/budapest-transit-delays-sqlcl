-- liquibase formatted sql
-- changeset KFG:1797265557413 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_chosen_route.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_chosen_route.sql:null:d722f15a21fdd8469335fed69f7e8168597665c8:create

create table kfg.kfg_chosen_route (
    route_short_name varchar2(16 byte),
    route_id         varchar2(64 byte),
    note             varchar2(200 byte)
);

-- changeset KFG:1797265557529 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_chosen_route.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_chosen_route.sql:null:af3dc8cd38f08510d659fb82118ed28bd9ca8ded:create

alter table kfg.kfg_chosen_route add primary key ( route_short_name )
    using index enable;

