create or replace type kfg.kfg_proto_field as object (
        field_no   integer,
        wire_type  integer,
        varint_val number,
        fixed_val  binary_double,
        bytes_val  blob
);
/


-- sqlcl_snapshot {"hash":"b1979718765ec2e94af5b50d1b04ab6a4b286968","type":"TYPE_SPEC","name":"KFG_PROTO_FIELD","schemaName":"KFG","sxml":""}