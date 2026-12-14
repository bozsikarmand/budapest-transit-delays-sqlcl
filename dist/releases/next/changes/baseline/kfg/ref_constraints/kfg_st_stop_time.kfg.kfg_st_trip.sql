-- liquibase formatted sql
-- changeset KFG:1797265557292 stripComments:false  logicalFilePath:baseline/kfg/ref_constraints/kfg_st_stop_time.kfg.kfg_st_trip.sql
-- sqlcl_snapshot src/database/kfg/ref_constraints/kfg_st_stop_time.kfg.kfg_st_trip.sql:null:eb15e5a5621d3e1bcdcd0bad7caa380dbb8a4782:create

alter table kfg.kfg_st_stop_time
    add
        foreign key ( trip_id )
            references kfg.kfg_st_trip ( trip_id )
        enable;

