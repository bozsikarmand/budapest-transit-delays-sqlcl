-- liquibase formatted sql
-- changeset KFG:1797265557441 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_agg_scheduled.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_agg_scheduled.sql:null:36b17c2a94cd497caf1b6209278c570db2427a0d:create

create table kfg.kfg_agg_scheduled (
    route_id        varchar2(64 byte) not null enable,
    nap             date not null enable,
    ora             number(*, 0) not null enable,
    scheduled_trips number(*, 0) default 0 not null enable
);

-- changeset KFG:1797265557510 stripComments:false  logicalFilePath:baseline/kfg/tables/kfg_agg_scheduled.sql
-- sqlcl_snapshot src/database/kfg/tables/kfg_agg_scheduled.sql:null:6d45454cc7c79cf9ad5920c053b94ba32e5c56da:create

alter table kfg.kfg_agg_scheduled
    add constraint kfg_agg_scheduled_pk
        primary key ( route_id,
                      nap,
                      ora )
            using index enable;

