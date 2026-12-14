-- liquibase formatted sql
-- changeset KFG:1797265555641 stripComments:false  logicalFilePath:baseline/kfg/indexes/kfg_rt_stu_ix2.sql
-- sqlcl_snapshot src/database/kfg/indexes/kfg_rt_stu_ix2.sql:null:60a2a60d0810e811cd58e518c4ea17642caebd38:create

create index kfg.kfg_rt_stu_ix2 on
    kfg.kfg_rt_stop_time_update (
        trip_id,
        stop_sequence,
        observed_at
    );

