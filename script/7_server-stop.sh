#!/bin/bash
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

# With 'tmux kill-server' the worldserver was killed at once, and everything since the last
# save of a character was lost. SIGTERM is a normal shutdown: it saves all characters.
STOP_TIMEOUT=120

# Run in the console of a server, this script would end together with that tmux session.
trap '' HUP

stop_server() {
    local server=$1 session=$2 pids waited=0
    pids="$(server_pids "$server")"

    if [ -n "$pids" ]; then
        echo "Stopping $server..."
        kill -TERM $pids
        # a server that was suspended with Ctrl-Z only gets the signal when it runs again
        kill -CONT $pids
        while [ -n "$(server_pids "$server")" ] && [ $waited -lt $STOP_TIMEOUT ]; do
            sleep 1
            waited=$((waited + 1))
        done
        if [ -n "$(server_pids "$server")" ]; then
            echo "WARNING: $server did not stop in $STOP_TIMEOUT seconds and is killed, unsaved progress is lost"
            kill -KILL $(server_pids "$server")
        fi
    fi

    tmux kill-session -t "=$session" 2>/dev/null
    echo "$server is stopped"
}

stop_server worldserver "$WORLDSERVER_SESSION"
stop_server authserver "$AUTHSERVER_SESSION"
