#!/bin/bash
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

confirm "This will configure the server and delete all random bots."

ETC="${SERVER_ROOT}/env/dist/etc"
[ -f "${ETC}/worldserver.conf.dist" ] || die "no default config files, type 'compile' first"
require_server_stopped

##########################################################################################
# Enable mysql server
##########################################################################################
sudo service mysql start || die "start mysql"


##########################################################################################
# Create acore account
##########################################################################################
sudo mysql -u root -e "
    CREATE DATABASE IF NOT EXISTS acore_auth;
    CREATE USER IF NOT EXISTS 'acore'@'%' IDENTIFIED BY 'acore';
    GRANT ALL PRIVILEGES ON *.* TO 'acore'@'%';
    FLUSH PRIVILEGES;" || die "create the acore database user"


##########################################################################################
# Ensure all folder and files are accesible for the current user
##########################################################################################
mkdir -p /tmp/ac/logs
sudo find "${ROOT_DIR}/_server/" -user root -exec chown "$USER": {} +


##########################################################################################
# Merge our settings with the default config files. The default line of a setting that we
# set is left out: the server reports every setting that is in a file twice.
##########################################################################################
merge_config() {
    local ours="${ROOT_DIR}/config/$1" dist="${ETC}/$1.dist" result="${ETC}/$1"
    [ -f "$ours" ] && [ -f "$dist" ] || die "config $1: $ours or $dist is missing"
    awk '
        { sub(/\r$/, ""); key = "" }
        /^[ \t]*[^#\[ \t]/ && index($0, "=") {
            key = substr($0, 1, index($0, "=") - 1)
            gsub(/^[ \t]+|[ \t]+$/, "", key)
        }
        FNR == NR { if (key != "") ours[key] = 1; print; next }
        FNR == 1 { print "" }
        !(key in ours) { print }
    ' "$ours" "$dist" > "${result}.new" && mv -f "${result}.new" "$result" || die "config $1"
}

merge_config authserver.conf
merge_config worldserver.conf
merge_config modules/playerbots.conf
merge_config modules/playerbots-ah.conf


##########################################################################################
# Apply server realm configuration
##########################################################################################
"${ROOT_DIR}/script/update_realm_ip.sh"
"${ROOT_DIR}/script/update_realm_name.sh"


##########################################################################################
# Clear playerbots account and characters (enforces performance and bot levels balance)
##########################################################################################
"${ROOT_DIR}/script/clear_playerbots.sh" || die "clear the random bots"

echo "Executed... next: start"
