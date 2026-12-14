-- liquibase formatted sql
-- changeset  SqlCl:1797266707985 stripComments:false logicalFilePath:_custom/mark_ntfy_topic_secret.sql
-- sqlcl_snapshot dist/releases/next/changes/fix-config-safe-view/_custom/mark_ntfy_topic_secret.sql:null:null:custom



-- Anyone who knows the ntfy topic can subscribe to the alerts, so the topic is
-- a secret. This is a data change, and SQLcl stage diffs DDL only: hence a
-- custom file. Idempotent. (Liquibase reads any comment line that starts with
-- the word "changeset" as a new header, so keep that word mid-line here.)
update kfg_config
   set is_secret = 1
 where key = 'NTFY_TOPIC'
   and is_secret = 0;
