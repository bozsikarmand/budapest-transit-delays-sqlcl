#!/usr/bin/env bash
# ============================================================================
# scripts/install_aop.sh - install the APEX Office Print (AOP) PL/SQL API into
# KFG from your own AOP download. AOP is a commercial product of United Codes:
# its code is not in this repository and not in any release. Without it the
# app still works; only the PDF report is unavailable.
#
#   scripts/install_aop.sh <path to the AOP download, the folder with db/>
#
# Then put the API key from apexofficeprint.com into .env as AOP_API_KEY and
# run ./run.sh install (or scripts/sql.sh "@docker/set_keys.sql ...").
# Needs host SQLcl on PATH and a .env from ./run.sh up.
# ============================================================================
set -euo pipefail
aop="${1:?usage: scripts/install_aop.sh <AOP download folder containing db/>}"
[[ -f "${aop}/db/aop_db_pkg.sql" ]] || { echo "ERROR: ${aop}/db/aop_db_pkg.sql not found" >&2; exit 1; }
repo="$(cd "$(dirname "$0")/.." && pwd)"
db="$(cd "${aop}/db" && pwd)"
# Only the PL/SQL API: the modal plug-in package and the sample objects are not needed.
"${repo}/scripts/sql.sh" "@${db}/aop_db_pkg.sql
@${db}/aop_db_native_compile_pkg.sql
select object_name, object_type, status from user_objects where object_name like 'AOP%' order by 1, 2;"
