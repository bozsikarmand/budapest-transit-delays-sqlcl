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


-- sqlcl_snapshot {"hash":"97fd4fae0434afd104f6d40dc298082d9765e6b9","type":"VIEW","name":"KFG_VW_CONFIG_SAFE","schemaName":"KFG","sxml":""}