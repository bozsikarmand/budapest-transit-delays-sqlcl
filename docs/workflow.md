# Change lifecycle

How a change gets from the development schema to a GitHub Release, shown on
release 1.1.0. The commands run in SQLcl connected as KFG
(`scripts/sql.sh` opens such a session from `.env`), from the repository root.

## The change

`kfg_vw_config_safe` is meant to show the configuration with secrets masked.
It returned `'<titok>'` for secret rows but NULL for every other row, so it
showed nothing. The fix is one `else value`. Applying only that fix would
have exposed `NTFY_TOPIC`, which was not marked secret. Anyone who knows an
ntfy topic can subscribe to its alerts. So the release also had to mark the
topic secret.

That gives the two kinds of change a release can carry:

| Change | Kind | How it gets into the release |
|---|---|---|
| View definition | DDL | `project export`, then `project stage` diffs it |
| `NTFY_TOPIC` secret flag | data | `project stage add-custom`, written by hand |

## Steps

1. Branch, then change the development schema:

   ```sql
   -- git switch -c fix-config-safe-view
   create or replace view kfg_vw_config_safe as
   select key, case when is_secret = 1 then '<titok>' else value end as value,
          is_secret, updated_at
   from kfg_config;
   update kfg_config set is_secret = 1 where key = 'NTFY_TOPIC';
   commit;
   ```

2. Add a test (`tests/test_conf.pkb`). It checks that non-secret values are
   shown, secret ones are masked, `set_value` keeps the secret flag and no
   secret row leaks through the view. Run `@tests/run_tests.sql`.

3. Export and commit the source:

   ```text
   project export        -- only src/database/kfg/views/kfg_vw_config_safe.sql changes
   git commit
   ```

4. Stage. SQLcl compares the branch with `main` and writes the changesets:

   ```text
   project stage
   project stage add-custom -file-name mark_ntfy_topic_secret.sql
   ```

   The custom file gets an idempotent
   `update kfg_config set is_secret = 1 where key = 'NTFY_TOPIC' and is_secret = 0`.
   Commit `dist/`.

5. Merge to `main`, release, tag:

   ```text
   git merge --no-ff fix-config-safe-view
   project release -version 1.1.0     -- dist/releases/next -> dist/releases/1.1.0
   git commit; git tag -a v1.1.0
   ```

6. Run `scripts/ci.sh` locally, or push and let CI run it. The tag becomes a
   GitHub Release with `budapest-transit-delays-1.1.0.zip`.

To deploy a release elsewhere: `project deploy -file <zip>` as the schema
owner, after the provisioning in `docker/sys_setup.sql`. Liquibase applies
only the changesets the target has not seen yet.

## What the checks caught

Two real defects, both before anything was pushed:

- **Changelog parse error in 1.1.0.** The first version of the custom file
  had a comment line that began with the word "changeset". Liquibase reads
  such a line as the header of a new changeset, so the whole changelog
  failed to parse. The fresh-install check stopped it. The comment was
  reworded, and the tag was moved to the fixed commit (it had not been pushed).
- **Job start dates moved by one hour.** The scheduler jobs are exported with
  zone-less start timestamps. The deploy ran in a UTC container and the
  export ran on a host in Europe/Budapest, so each round trip moved the
  dates by the offset. The drift check showed the diff. All SQLcl sessions
  now run with `TZ=UTC`.

Release 1.2.0 (the AOP report) added three more:

- **Binary static file breaks `project stage`.** SQLcl 26.3 reads changed
  APEXLang files as UTF-8 text, and a `.docx` template made the stage fail
  with `MalformedInputException`. The template is now a base64 text file.
- **Hand-written APEXLang drifts.** Page 11, its list entry and the messages
  were written by hand and imported. The import adds identifiers
  (`executionMappingIdentifier`) and the export orders components its own
  way, so a fresh deploy exported differently from the source. The drift
  check failed. The release was rolled back locally, the exported form was
  committed as the source, and the release was redone. Rule since then:
  after hand-editing APEXLang, import, export, and commit the export.
- **Test arithmetic.** Four base64 characters decode to three bytes, so the
  first magic-byte check compared `PK\x03` with `PK`. The test now takes two
  bytes.

Release 1.2.1 fixed what CI cannot see:

- **The AOP call itself.** CI runs without AOP, so 1.2.0 passed every check
  and still failed on the first call with a real API key ("The AOP Server
  can not process your request"). A base64 template has no file name, and
  AOP needs `g_template_type` to know it is a docx. The fix went out as a
  patch release through the same lifecycle; the 1.2.0 tag was not rewritten.
  The AOP test runs wherever AOP and a key are installed, and it uses the
  daily cache, so it costs at most one print a day.
- **Number format.** The first real PDF showed `1,509,544` and mixed `89` and
  `89.5`. The data source now formats numbers itself (`1 509 544`, `89,0`),
  and a test checks the format.

Release 1.2.2 fixed two defects that came with the baseline. The tests had
passed because neither case was covered:

- **Repeated alerts.** `build_alerts` compared keys made of `route_id` with
  keys made of `route_short_name`, so every hourly rebuild pushed the alerts
  of the day again. Three rebuilds with a logging stub of `kfg_notify` sent
  three messages before the fix and one after it. The test suite does not
  cover this yet.
- **Prediction from whole days.** `build_prediction` promised the score of
  the same hour on earlier days but averaged the scores of the whole days. A
  new test failed on the old code (4.2 instead of 100).
- **A test that failed late in the evening.** Between 23:00 and midnight the
  next hour belongs to the next day, but the older prediction test looked for
  today's row.

One more finding needed no fix. After the first deploy, the re-export wrote
the check constraint of `kfg_rt_raw` with normalised spacing. The DDL and
the hash were unchanged, so the normalised text was committed and later
round trips are stable.

Release 1.2.3 changed only the APEX app: with fewer than 3 history days the
analysis page shows "not enough data" instead of a predicted score. Two
points about the lifecycle:

- **No release folder for an app-only change.** `project stage` rewrote only
  `dist/releases/apex/`, and `project release` stopped because
  `dist/releases/next` did not exist. The app changeset runs on change, so
  any deploy brings the new app; the release consisted of the version bump
  in `.dbtools/project.config.json` and the tag.
- **The export orders messages by name.** The two new messages were added at
  the end of `messages.apx` by hand; the export moved them. The exported
  form was committed before the final stage, and the drift check passed.

Release 1.2.4 fixed two defects in one view, `kfg_vw_dep_delay_obs`:

- **Implausible delays.** Delays outside -5 minutes to +3 hours are bad data
  and no longer reach the metrics.
- **Service-day start.** Static departure times count from noon minus 12
  hours, not from midnight. The two differ by one hour on the clock-change
  days. The new tests failed on the old view.

Release 1.2.5 is app-only like 1.2.3: the home page showed whole minutes as
"1," because the number format `D9` leaves a zero decimal out; `D0` prints it.

## AI-assisted work

This repository was built with Claude Code, an AI coding agent working in
the terminal. It used the SQLcl command line: `project` commands, test runs
and deploys against the local stack. The same rules apply to its changes as
to anyone's:

- **The agent works only on the local stack.** It has no credentials for any
  shared database. Its container and volume names are fixed (`btd-sqlcl-*`),
  and other containers on the machine are off limits.
- **Every change goes through the lifecycle above.** There are no manual
  hotfixes on a database. If a change is not in a release, it does not exist.
- **CI decides, not the agent.** A release is tagged only after
  `scripts/ci.sh` passes. Both defects above were the agent's own and were
  caught there.
- **A person reviews before anything leaves the machine.** Commits stay local
  until the owner has read the diff and approved the push.
- **Secrets stay out of view.** Passwords and API keys come from `.env` and
  are never printed. The export rules keep the secret configuration row out
  of git.

SQLcl also has a Model Context Protocol server (`sql -mcp`). It gives an
agent database tools over saved connections instead of a shell. It was not
used here. The CLI already covered the project commands, and with a shell
the whole lifecycle, git included, stays in one place. If the MCP server
were used, the same rules would apply: give it a saved connection to the
local KFG schema only.
