-- liquibase formatted sql
-- changeset KFG:1797265557549 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_pred_next.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_pred_next.sql:null:7615536b2c4e2cce35d4117943059aaac54653a7:create

create table kfg.kfg_pred_next (
    route_id    varchar2(64 byte) not null enable,
    pred_nap    date not null enable,
    pred_ora    number(*, 0) not null enable,
    pred_score  number,
    days_used   number(*, 0) default 0 not null enable,
    computed_at timestamp(6) not null enable
);

-- changeset KFG:1797265557719 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_pred_next.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_pred_next.sql:null:b2fd5c0d7e0167b540509ca12b3035a51aca5b90:create

alter table kfg.kfg_pred_next
    add constraint kfg_pred_next_pk
        primary key ( route_id,
                      pred_nap,
                      pred_ora )
            using index enable;

