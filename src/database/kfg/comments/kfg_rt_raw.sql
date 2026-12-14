comment on table kfg.kfg_rt_raw is
    'Nyers GTFS-RT feed futasok: minden lekerdezesi kiserlet egy sor, payload valtozatlanul';

comment on column kfg.kfg_rt_raw.parse_status is
    'NEW=feldolgozasra var, OK=sikeres parse, ERROR=parse hiba, DUPLICATE=ismert feed_timestamp ujboli letoltese';


-- sqlcl_snapshot {"hash":"a6fb6cdff5835aa450d981f6a8de63c3c5783d4c","type":"COMMENT","name":"KFG_RT_RAW","schemaName":"kfg","sxml":""}