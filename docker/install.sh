#!/usr/bin/env bash
# ============================================================================
# docker/install.sh - provision KFG and deploy a SQLcl project artifact.
# Runs inside the sqlcl tool container (./run.sh install [artifact.zip]).
#
#   no argument      build an artifact from the working tree (dist/) and
#                    deploy it: what CI does for every push
#   artifact.zip     deploy that artifact as is, e.g. a downloaded release
#
# Liquibase records every changeset it runs, so rerunning is safe: only new
# changesets are applied and table data is kept.
# ============================================================================
set -euo pipefail
cd /work
S=/work/docker/sqlcl.sh
: "${KFG_PASSWORD:?}" "${APEX_ADMIN_PASSWORD:?}"
t0=$SECONDS
step() { echo; echo "== $* ($(( SECONDS - t0 ))s)"; }

artifact="${1:-}"

step "1/4 SYS: KFG schema, grants, network ACL, APEX workspace"
$S sys @docker/sys_setup.sql "\"${KFG_PASSWORD}\"" "\"${APEX_ADMIN_PASSWORD}\""

# /work is read-only: SQLcl writes artifacts and logs into a scratch copy.
rm -rf /tmp/proj && mkdir -p /tmp/proj
tar -C /work --exclude=./artifact --exclude=./var --exclude=./.git -cf - . | tar -C /tmp/proj -xf -
cd /tmp/proj

if [[ -z "${artifact}" ]]; then
  step "2/4 Build artifact from the working tree"
  $S kfg "project gen-artifact -name btd -version local -force" | grep -vE '^\s*$' | tail -5
  artifact=/tmp/proj/artifact/btd-local.zip
else
  [[ "${artifact}" = /* ]] || artifact="/work/${artifact}"
  [[ -f "${artifact}" ]] || { echo "ERROR: artifact not found: ${artifact}" >&2; exit 1; }
  step "2/4 Use artifact $(basename "${artifact}")"
fi

step "3/4 Deploy (Liquibase via SQLcl project deploy)"
mkdir -p /tmp/lb
$S kfg "project deploy -file ${artifact} -log-path /tmp/lb" | tee /tmp/deploy.log | grep -E 'Running Changeset|Operation completed|ERROR|ORA-' | tail -15
if ! grep -q 'Operation completed successfully' /tmp/deploy.log || grep -qE '^(ORA-|Error)' /tmp/deploy.log; then
  echo "ERROR: deploy failed. Full log:" >&2; cat /tmp/deploy.log >&2; exit 1
fi
cd /work

step "4/4 Environment settings, optional keys, check"
$S kfg @docker/post_deploy.sql "\"${NTFY_TOPIC:-}\""
$S kfg @docker/set_keys.sql "\"${GROQ_API_KEY:-}\"" "\"${BKK_API_KEY:-}\"" "\"${AOP_API_KEY:-}\""
$S kfg @docker/check.sql
echo "Install finished in $(( SECONDS - t0 ))s."
