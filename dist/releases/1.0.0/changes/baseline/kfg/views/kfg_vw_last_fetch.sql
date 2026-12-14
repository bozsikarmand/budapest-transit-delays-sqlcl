-- liquibase formatted sql
-- changeset KFG:1797265557803 stripComments:false  logicalFilePath:baseline/kfg/views/kfg_vw_last_fetch.sql
-- sqlcl_snapshot src/database/kfg/views/kfg_vw_last_fetch.sql:null:ac845a5a07ac7a3bf920d07381be66c48c6c5f59:create

create or replace force editionable view kfg.kfg_vw_last_fetch (
    feed_type,
    utolso_fetch,
    utolso_sikeres
) as
    select
        feed_type,
        max(fetched_at) as utolso_fetch,
        max(
            case
                when http_status = 200 then
                    fetched_at
            end
        )               as utolso_sikeres
    from
        kfg_rt_raw
    group by
        feed_type;

