-- liquibase formatted sql
-- changeset KFG:1797265557731 stripComments:false  logicalFilePath:baseline/kfg/type_specs/kfg_proto_field.sql
-- sqlcl_snapshot src/database/kfg/type_specs/kfg_proto_field.sql:null:b1979718765ec2e94af5b50d1b04ab6a4b286968:create

create or replace type kfg.kfg_proto_field as object (
        field_no   integer,
        wire_type  integer,
        varint_val number,
        fixed_val  binary_double,
        bytes_val  blob
);
/

