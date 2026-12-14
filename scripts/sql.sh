#!/usr/bin/env bash
# Host SQLcl as KFG against the local stack (credentials from .env, never on
# the command line). Usage:
#   scripts/sql.sh                 interactive session
#   scripts/sql.sh "<command>"     run one command (e.g. "project export"), then exit
set -euo pipefail
cd "$(dirname "$0")/.."
set -a; . ./.env; set +a
# Fixed session time zone: job start dates are exported as zone-less
# timestamps, so deploy and export must agree on the zone (see docs).
export TZ=UTC
login=$(mktemp /tmp/btd-login-XXXXXX.sql)
trap 'rm -f "${login}"' EXIT
{
  echo "set feedback off"
  echo "connect kfg/\"${KFG_PASSWORD}\"@//localhost:${DB_PORT:-1541}/FREEPDB1"
  echo "set feedback on"
  if [[ $# -gt 0 ]]; then echo "$*"; echo "exit"; fi
} > "${login}"
if [[ $# -gt 0 ]]; then sql -S -L /nolog @"${login}"; else sql -L /nolog @"${login}"; fi
