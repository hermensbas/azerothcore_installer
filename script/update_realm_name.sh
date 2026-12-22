#!/bin/bash
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

# param 1 (optional, default: REALM_NAME of settings.env)
REALM_NAME="${1:-$REALM_NAME}"
[ -n "$REALM_NAME" ] || die "REALM_NAME is empty: set it in settings.env or give it as first parameter"

echo " "
echo "###########################################################################################"
if table_exists acore_auth realmlist; then
    run_sql "${ROOT_DIR}/sql/update_realm_name.sql" REALM_NAME "$REALM_NAME" || die "update the realm name"
    echo "Server realm NAME updated: ${REALM_NAME}"
else
    echo "Server realm NAME is NOT set: the first start of the server creates the database."
    echo "After that start, run: ${ROOT_DIR}/script/update_realm_name.sh"
fi
echo "###########################################################################################"
