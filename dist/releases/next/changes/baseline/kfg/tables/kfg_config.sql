-- liquibase formatted sql
-- changeset KFG:1797265557409 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_config.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_config.sql:null:06871e123ff1c5850b3b65b39393a31190f3a39f:create

create table kfg.kfg_config (
    key        varchar2(100 byte),
    value      varchar2(4000 byte),
    is_secret  number(*, 0) default 0 not null enable,
    updated_at timestamp(6) default systimestamp not null enable
);

-- changeset KFG:1797265557533 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_config.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_config.sql:null:0a45f87ce2e7a4666505b9808e39a5f71f14b3a6:create

alter table kfg.kfg_config add primary key ( key )
    using index enable;

