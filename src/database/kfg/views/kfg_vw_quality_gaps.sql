create or replace force editionable view kfg.kfg_vw_quality_gaps (
    ora,
    ora_budapest,
    feed_type,
    lekerdezesek,
    sikeresek,
    hibasak,
    percek_lefedve,
    atlag_meret_b,
    elso_fetch,
    utolso_fetch,
    allapot
) as
    select
        q.ora,
        q.ora_budapest,
        q.feed_type,
        q.lekerdezesek,
        q.sikeresek,
        q.hibasak,
        q.percek_lefedve,
        q.atlag_meret_b,
        q.elso_fetch,
        q.utolso_fetch,
        'LYUK' as allapot
    from
        kfg_vw_quality_hourly q
    where
        q.sikeresek < case q.feed_type
            when 'ALERTS' then
                9
            else
                45
                      end;


-- sqlcl_snapshot {"hash":"eb2d44c3cbf003f32654d7b9c83034f40498ee4a","type":"VIEW","name":"KFG_VW_QUALITY_GAPS","schemaName":"KFG","sxml":""}