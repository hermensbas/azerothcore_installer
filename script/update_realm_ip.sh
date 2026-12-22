#!/bin/bash
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

# param 1 (optional, default: REALM_IP of settings.env)
REALM_IP="${1:-$REALM_IP}"
[ -n "$REALM_IP" ] || die "REALM_IP is empty: set it in settings.env or give it as first parameter"

echo " "
echo "###########################################################################################"
if table_exists acore_auth realmlist; then
    run_sql "${ROOT_DIR}/sql/update_realm_ip.sql" REALM_IP "$REALM_IP" || die "update the realm ip"
    echo "Server realm IP updated: ${REALM_IP}"
else
    echo "Server realm IP is NOT set: the first start of the server creates the database."
    echo "After that start, run: ${ROOT_DIR}/script/update_realm_ip.sh"
fi
echo "###########################################################################################"
