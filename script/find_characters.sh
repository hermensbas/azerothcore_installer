#!/bin/bash
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

# param 1
[ -n "$1" ] || die "first parameter 'ACCOUNT_NAME' is required"

run_sql "${ROOT_DIR}/sql/find_character.sql" ACCOUNT_NAME "$1" || die "find the characters"

echo "Find character executed..."
