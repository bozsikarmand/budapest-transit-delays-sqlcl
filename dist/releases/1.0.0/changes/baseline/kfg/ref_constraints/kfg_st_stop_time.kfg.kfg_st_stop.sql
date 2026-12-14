-- liquibase formatted sql
-- changeset KFG:1797265557298 stripComments:false  logicalFilePath:baseline/kfg/ref_constraints/kfg_st_stop_time.kfg.kfg_st_stop.sql
-- sqlcl_snapshot src/database/kfg/ref_constraints/kfg_st_stop_time.kfg.kfg_st_stop.sql:null:9b890296638425951d96ce23c9cd5fb627df0473:create

alter table kfg.kfg_st_stop_time
    add
        foreign key ( stop_id )
            references kfg.kfg_st_stop ( stop_id )
        enable;

