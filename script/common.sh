#!/bin/bash

##########################################################################################
# Shared by all scripts (sourced, not run).
# The installer folder comes from the location of this file and the settings are read from
# settings.env on every run, so the scripts work from any folder and a change in settings.env
# does not need a new setup.sh.
##########################################################################################
ROOT_DIR="$(cd -P -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
set -a; source "${ROOT_DIR}/settings.env" || exit 1; set +a

DOWNLOAD_ROOT="${ROOT_DIR}/_download"
SERVER_ROOT="${ROOT_DIR}/_server/azerothcore"
DATAPATH="${SERVER_ROOT}/env/dist/bin"

AUTHSERVER_SESSION="auth-session"
WORLDSERVER_SESSION="world-session"

die() {
    echo "FAILED: $*" >&2
    exit 1
}

confirm() {
    local REPLY
    read -p "$1 Are you sure? (Y)es/(N)o: " -n 1 -r
    echo " "
    [[ $REPLY =~ ^[Yy]$ ]] || exit 0
}

# pids of the given server (worldserver / authserver) of this installer
server_pids() {
    local pid
    for pid in $(pgrep -x "$1"); do
        # a rebuilt binary shows as "<path> (deleted)"
        [[ "$(readlink "/proc/${pid}/exe")" == "${DATAPATH}/$1"* ]] && echo "$pid"
    done
}

require_server_stopped() {
    if [ -n "$(server_pids worldserver)$(server_pids authserver)" ]; then
        die "the server is running, type 'stop' first"
    fi
}

table_exists() {
    [ -n "$(sudo mysql -u root -N -B -e "SELECT 1 FROM information_schema.TABLES WHERE TABLE_SCHEMA='$1' AND TABLE_NAME='$2'")" ]
}

# run_sql <file> [<name> <value>]...   replaces {{name}} in the file with the value, as SQL text
run_sql() {
    local sql value
    sql="$(<"$1")" || return 1
    shift
    while [ $# -gt 1 ]; do
        value="${2//\\/\\\\}"
        value="${value//\'/\'\'}"
        sql="${sql//"{{$1}}"/"$value"}"
        shift 2
    done
    sudo mysql -u root <<< "$sql"
}
