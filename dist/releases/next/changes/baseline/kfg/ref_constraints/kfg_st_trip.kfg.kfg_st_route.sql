-- liquibase formatted sql
-- changeset KFG:1797265557480 stripComments:false  logicalFilePath:baseline/kfg/ref_constraints/kfg_st_trip.kfg.kfg_st_route.sql
-- sqlcl_snapshot src/database/kfg/ref_constraints/kfg_st_trip.kfg.kfg_st_route.sql:null:56fc7f3de87e391509457186044c0730c93205e1:create

alter table kfg.kfg_st_trip
    add
        foreign key ( route_id )
            references kfg.kfg_st_route ( route_id )
        enable;

