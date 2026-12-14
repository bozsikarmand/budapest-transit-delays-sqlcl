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


-- sqlcl_snapshot {"hash":"eda6ca3d40e628d3be7be4767e4b440abee3e28a","type":"VIEW","name":"KFG_VW_CONFIG_SAFE","schemaName":"KFG","sxml":""}