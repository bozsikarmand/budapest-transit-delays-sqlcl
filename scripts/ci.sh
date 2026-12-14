#!/usr/bin/env bash
# ============================================================================
# scripts/ci.sh - the CI checks, runnable locally against the compose stack
# (./run.sh up first). Destroys and recreates the KFG schema.
#
#   1. fresh install   reset, deploy the working tree, run the PL/SQL tests,
#                      smoke-test the app over HTTP
#   2. upgrade         reset, deploy the latest release tag, then deploy the
#                      working tree on top of it
#   3. drift           export the upgraded schema with SQLcl and require
#                      that src/ is unchanged: the database built from the
#                      release history equals the source in git
#
# Needs: git, curl, host SQLcl on PATH (for export), a .env from ./run.sh up.
# ============================================================================
set -euo pipefail
cd "$(dirname "$0")/.."
set -a; . ./.env; set +a

t0=$SECONDS
step() { echo; echo "######## $* ($(( SECONDS - t0 ))s)"; }
fail() { echo "FAIL: $*" >&2; exit 1; }

smoke() {
  local body code jar
  body=$(mktemp); jar=$(mktemp)
  code=$(curl -sL -c "${jar}" -b "${jar}" -o "${body}" -w '%{http_code}' \
    "http://localhost:${ORDS_PORT:-8201}/ords/r/kfg/kesfig/")
  grep -q '<title>Áttekintő' "${body}" || code="${code} (title missing)"
  rm -f "${body}" "${jar}"
  [[ "${code}" == 200 ]] || fail "app home page: HTTP ${code}"
  echo "Smoke test: home page 200."
}

tests() {
  local out
  out=$(./run.sh test 2>&1) || true
  echo "${out}" | grep -E 'TESZTEK:|FAIL|HIBA|ORA-' || true
  echo "${out}" | grep -q 'TESZTEK: [0-9]* sikeres, 0 sikertelen' || { echo "${out}" | tail -40; fail "PL/SQL tests"; }
}

# Test packages are installed into KFG by the test run; drop them before the
# export so the drift check sees only release content.
drop_test_packages() {
  scripts/sql.sh "begin for p in (select object_name from user_objects where object_type = 'PACKAGE' and object_name like 'KFG_TEST%') loop execute immediate 'drop package ' || p.object_name; end loop; end;
/" >/dev/null
}

step "1/3 Fresh install of the working tree"
./run.sh reset >/dev/null
./run.sh install
tests
smoke

step "2/3 Upgrade from the latest release"
prev=$(git describe --tags --abbrev=0 --match 'v*' "$(git rev-parse HEAD)^" 2>/dev/null || true)
if [[ -n "${prev}" ]]; then
  echo "Previous release: ${prev}"
  wt=$(mktemp -d)
  git worktree add -q --detach "${wt}" "${prev}"
  mkdir -p artifact
  ( cd "${wt}" && sql -S /nolog <<< "project gen-artifact -name btd-prev -version ${prev#v} -force
exit" >/dev/null )
  cp "${wt}/artifact/btd-prev-${prev#v}.zip" artifact/btd-prev.zip
  git worktree remove --force "${wt}"
  ./run.sh reset >/dev/null
  ./run.sh install artifact/btd-prev.zip
  ./run.sh install
  tests
  smoke
else
  echo "No earlier release tag: upgrade test skipped."
fi

step "3/3 Drift: export the deployed schema and compare with git"
drop_test_packages
scripts/sql.sh "project export" | tail -2
if ! git diff --quiet -- src/ || [[ -n "$(git status --porcelain -- src/)" ]]; then
  git status --short -- src/
  git diff --stat -- src/
  fail "the deployed schema differs from src/ (drift)"
fi
echo "No drift: src/ matches the deployed schema."

echo; echo "All CI checks passed in $(( SECONDS - t0 ))s."
