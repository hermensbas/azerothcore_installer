#!/bin/bash
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

require_server_stopped

if ! table_exists acore_playerbots playerbots_random_bots; then
    echo "No playerbots to delete: the databases are created at the first start of the server."
    exit 0
fi

run_sql "${ROOT_DIR}/sql/clear_playerbots.sql" || die "delete the playerbots"

echo "Playerbots accounts and characters deleted..."
