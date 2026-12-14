-- liquibase formatted sql
-- changeset KFG:1797265557735 stripComments:false  logicalFilePath:baseline/kfg/type_specs/kfg_position.sql
-- sqlcl_snapshot src/database/kfg/type_specs/kfg_position.sql:null:1bd9590bb91b9290897c6ad9f575b45147d38aa2:create

create or replace type kfg.kfg_position as object (
        latitude  binary_double,
        longitude binary_double,
        bearing   binary_double,
        speed     binary_double
);
/

