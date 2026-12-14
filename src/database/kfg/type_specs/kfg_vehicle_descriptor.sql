create or replace type kfg.kfg_vehicle_descriptor as object (
        vehicle_id    varchar2(256),
        label         varchar2(128),
        license_plate varchar2(32)
);
/


-- sqlcl_snapshot {"hash":"f50e5c1ec609eee8d4c328d3a6ce551d370031bb","type":"TYPE_SPEC","name":"KFG_VEHICLE_DESCRIPTOR","schemaName":"KFG","sxml":""}