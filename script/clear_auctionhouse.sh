#!/bin/bash
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

require_server_stopped
run_sql "${ROOT_DIR}/sql/clear_auctionhouse.sql" || die "clear the auction house"

echo "Auction house items deleted..."
