create or replace type kfg.kfg_alert as object (
        active_periods    kfg_time_range_list,
        informed_entities kfg_entity_selector_list,
        cause             integer,
        effect            integer,
        header_text       varchar2(4000),
        description_text  varchar2(4000)
);
/


-- sqlcl_snapshot {"hash":"3f40eaa67f30782717358091e34c893b9959e603","type":"TYPE_SPEC","name":"KFG_ALERT","schemaName":"KFG","sxml":""}