#!/bin/bash
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

# With 'tmux kill-server' the worldserver was killed at once, and everything since the last
# save of a character was lost. SIGTERM is a normal shutdown: it saves all characters.
STOP_TIMEOUT=120

# Run in the console of a server, this script would end together with that tmux session.
trap '' HUP

# true when a process is stopped by a debugger
waits_in_gdb() {
    grep -qs '^State:.t (tracing stop)' $(printf '/proc/%s/status ' "$@")
}

stop_server() {
    local server=$1 session=$2 pids waited=0
    pids="$(server_pids "$server")"

    if [ -n "$pids" ]; then
        echo "Stopping $server..."
        kill -TERM $pids
        # a server that was suspended with Ctrl-Z only gets the signal when it runs again
        kill -CONT $pids
        # At the prompt of GDB (after a crash or Ctrl-C) the server does not run, so it does not get the
        # signal. With 'continue' it does: it saves and stops, or ends when it has crashed. GDB also
        # stops it very shortly to pass the signal on, so look twice.
        if waits_in_gdb $pids && sleep 2 && waits_in_gdb $pids; then
            echo "$server waits in GDB, continue..."
            tmux send-keys -t "$session" "continue" C-m
        fi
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
