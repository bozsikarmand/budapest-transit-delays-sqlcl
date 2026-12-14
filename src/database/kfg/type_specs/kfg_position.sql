create or replace type kfg.kfg_position as object (
        latitude  binary_double,
        longitude binary_double,
        bearing   binary_double,
        speed     binary_double
);
/


-- sqlcl_snapshot {"hash":"1bd9590bb91b9290897c6ad9f575b45147d38aa2","type":"TYPE_SPEC","name":"KFG_POSITION","schemaName":"KFG","sxml":""}