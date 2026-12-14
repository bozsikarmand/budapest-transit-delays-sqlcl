-- liquibase formatted sql
-- changeset KFG:1797265557850 stripComments:false  logicalFilePath:baseline/kfg/views/kfg_vw_config_safe.sql
-- sqlcl_snapshot src/database/kfg/views/kfg_vw_config_safe.sql:null:97fd4fae0434afd104f6d40dc298082d9765e6b9:create

create or replace force editionable view kfg.kfg_vw_config_safe (
    key,
    value,
    is_secret,
    updated_at
) as
    select
        key,
        case
            when is_secret = 1 then
                '<titok>'
        end as value,
        is_secret,
        updated_at
    from
        kfg_config;

