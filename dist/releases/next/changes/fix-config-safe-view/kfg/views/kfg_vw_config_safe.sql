-- liquibase formatted sql
-- changeset KFG:1797266707409 stripComments:false  logicalFilePath:fix-config-safe-view/kfg/views/kfg_vw_config_safe.sql
-- sqlcl_snapshot src/database/kfg/views/kfg_vw_config_safe.sql:97fd4fae0434afd104f6d40dc298082d9765e6b9:eda6ca3d40e628d3be7be4767e4b440abee3e28a:alter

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
            else
                value
        end as value,
        is_secret,
        updated_at
    from
        kfg_config;

