alter table kfg.kfg_rt_alert_entity
    add
        foreign key ( alert_row_id )
            references kfg.kfg_rt_alert ( alert_row_id )
        enable;


-- sqlcl_snapshot {"hash":"e35368b2d9d2548f49692933c43cef954ff1575c","type":"REF_CONSTRAINT","name":"KFG_RT_ALERT_ENTITY.KFG.KFG_RT_ALERT","schemaName":"KFG","sxml":""}