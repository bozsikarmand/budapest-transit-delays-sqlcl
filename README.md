**English** · [Magyar](README.hu.md)

# Budapest Transit Delays: SQLcl Projects and CI/CD

The Oracle APEX app from
[budapest-transit-delays-apex](https://github.com/bozsikarmand/budapest-transit-delays-apex),
managed as a SQLcl project. The database schema and the APEX app live in git
as source. Every change goes through a feature branch and a versioned release,
and is deployed by Liquibase. CI proves each commit on an empty database.

The app itself collects real-time BKK (Budapest public transport) data every
minute and shows which lines run late, when and where. This repository is
about how that app is changed and shipped, not about the app.

## Status

December 2026. Releases: **1.0.0** (baseline of the running app) and
**1.1.0** (a fix shipped through the full lifecycle, see below).

## What CI checks on every push

`scripts/ci.sh`, run by `.github/workflows/ci.yml`:

1. **Fresh install.** Starts Oracle Database Free 23.26, ORDS 26.3 and APEX 26.2
   from scratch. It deploys an artifact built from the commit to an empty
   schema. Then it runs the PL/SQL test suite (71 tests) and checks over HTTP
   that the app home page returns 200.
2. **Upgrade.** Deploys the previous release tag, then the commit on top.
   This runs the same tests and smoke test.
3. **Drift.** Exports the upgraded schema with `project export` and fails
   if `src/` changes. The database built from the release history must equal
   the source in git.

A `v*` tag that passes becomes a GitHub Release with the artifact zip and its
SHA-256 checksum. The first CI run takes 20–30 minutes, mostly the APEX
installation. The deploys and checks take about 3 minutes.

## Quick start

Requirements: Docker with Compose v2 (or Podman), bash, about 20 GB disk,
4 GB RAM. SQLcl on the host is needed only for `project` commands and
`scripts/ci.sh`.

```bash
./run.sh up                 # Oracle Free + ORDS; first run installs APEX (15-30 min)
./run.sh install            # provision KFG, build an artifact from dist/, deploy it
./run.sh test               # PL/SQL tests
./run.sh demo               # synthetic demo data, no BKK key needed
```

App: http://localhost:8201/ords/r/kfg/kesfig/ (public, no login).

- `./run.sh install artifact/<name>.zip` deploys a given artifact, for
  example one downloaded from a GitHub Release.
- `./run.sh reset` drops the KFG schema and workspace.
- `scripts/ci.sh` runs the CI checks locally. It recreates the schema.

## Repository layout

| Path | Content |
|---|---|
| `src/database/kfg/` | Source: one file per object (tables, packages, views, jobs…) and the APEX app in APEXlang (`apex_apps/`) |
| `dist/releases/<version>/` | Released changesets, frozen once released |
| `dist/releases/next/` | Staged, unreleased changes (absent when nothing is pending) |
| `dist/install.sql` | Entry point of an artifact: `lb update` on `main.changelog.xml` |
| `.dbtools/` | SQLcl project settings and export filters |
| `tests/` | PL/SQL test packages; installed by the test run, never released |
| `docker/`, `run.sh` | Local stack, provisioning and deploy |
| `scripts/ci.sh` | The CI checks |

## Making a change

The full lifecycle, with the 1.1.0 release as the example, is in
[docs/workflow.md](docs/workflow.md). In short:

```text
git switch -c my-change
  change the dev schema (SQL, or App Builder for the app)
  project export                 -> src/ changes, commit them
  project stage                  -> dist/releases/next/changes/my-change/
  project stage add-custom ...   -> data changes, written by hand
  commit, merge to main
project release -version X.Y.Z   -> dist/releases/X.Y.Z/
git tag vX.Y.Z, push             -> CI, then GitHub Release
```

## Decisions

- **Seeds are custom changesets, not DML export.** `kfg_config` holds the
  BKK API key in a row marked secret, and DML export cannot leave out rows.
  The seed scripts use MERGE, so they are safe to rerun.
- **SYS grants are not exported.** The KFG user, its system privileges, the
  network ACL and the APEX workspace are provisioning. `docker/sys_setup.sql`
  sets them up before a deploy; the export filter leaves them out.
- **Scheduler jobs are released disabled.** A deploy never starts calls to
  external APIs. `scripts/enable_jobs.sql` enables them where wanted.
- **Every SQLcl session runs in UTC.** Job start dates are exported as
  timestamps without a time zone. A deploy and an export in different zones
  moved them by the zone offset; the drift check found it.
- **Environment values stay out of releases.** The ntfy topic and the API
  keys are set after the deploy (`docker/post_deploy.sql`,
  `docker/set_keys.sql`) from `.env`.

## AI-assisted changes

This repository was built with Claude Code. The agent ran SQLcl, wrote the
changesets and the CI, and made mistakes that the checks above caught before
anything was pushed. See [docs/workflow.md](docs/workflow.md#ai-assisted-work)
for the rules it works under and the examples.

## Licence

The repository has no licence file. The transit data comes from BKK OpenData
under CC BY 4.0.

## Author

Armand Viktor Bozsik
