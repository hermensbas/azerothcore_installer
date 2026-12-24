#!/bin/bash
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

[ -x "${DATAPATH}/worldserver" ] || die "the server is not compiled, type 'compile' first"
[ -f "${SERVER_ROOT}/env/dist/etc/worldserver.conf" ] || die "the server is not configured, type 'config' first"

##########################################################################################
# Check debug toggle
##########################################################################################
DEBUG_MODE=0
if [[ "$1" == "debug" ]]; then
    DEBUG_MODE=1
    command -v gdb > /dev/null || die "gdb is not installed, type 'sudo apt install gdb'"
    [ -z "$(server_pids worldserver)" ] || die "the worldserver is running already, type 'stop' first"
    readelf -S --wide "${DATAPATH}/worldserver" | grep -q '\.debug_info' || \
        die "the worldserver has no debug information, type 'compile_debug' first"
fi

##########################################################################################
# Paths for logs and crash dumps. The logs of the last run are deleted, but not while a
# server still writes to them. Crash logs stay.
##########################################################################################
export LOGS_PATH="/tmp/ac/logs"
export CRASHES_PATH="/tmp/ac/crashes"
if [ -z "$(server_pids worldserver)$(server_pids authserver)" ]; then
    rm -rf /tmp/ac/logs
fi
mkdir -p "$LOGS_PATH" "$CRASHES_PATH"

GDB_LOG="$CRASHES_PATH/worldserver_gdb_$(date +"%Y%m%d_%H%M%S").log"

##########################################################################################
# Helper to start a server in a tmux session
##########################################################################################
start_tmux_session() {
    local session_name=$1
    local server=$2
    local command=$3

    if tmux has-session -t "=$session_name" 2>/dev/null; then
        if [ -n "$(server_pids "$server")" ]; then
            echo "$server is already running in tmux session '$session_name'"
            return 0
        fi
        # a session that stayed after its server stopped or crashed
        tmux kill-session -t "=$session_name"
    fi

    # Create new session
    if tmux new-session -d -s "$session_name"; then
        echo "Created tmux session: $session_name"
    else
        echo "Error creating tmux session: $session_name"
        return 1
    fi

    # Export environment variables inside tmux
    tmux send-keys -t "$session_name" "export LOGS_PATH=$LOGS_PATH; export CRASHES_PATH=$CRASHES_PATH" C-m

    tmux send-keys -t "$session_name" "$command" C-m

    echo "Running '$command' in $session_name"
    echo
}

##########################################################################################
# Prepare commands
##########################################################################################

# Authserver via acore.sh for auto-restart
AUTH_CMD="${SERVER_ROOT}/acore.sh run-authserver"

# Worldserver
if [[ $DEBUG_MODE -eq 1 ]]; then

    #  via GDB (debuginfod downloads missing symbols real-time)
    echo
    echo "======================================================"
    echo " WORLD SERVER DEBUG MODE (GDB)"
    echo "------------------------------------------------------"
    echo " After a crash GDB saves the backtrace of all threads to:"
    echo "   $GDB_LOG"
    echo
    echo " The console ('wow') then shows the prompt (gdb). Look around there if you want,"
    echo " and type 'stop' in the normal shell to end it."
    echo
    echo " Server hangs? Press Ctrl-C in the console: GDB saves the same backtrace. Type"
    echo " 'continue' to go on. GDB does this once: after that, type 'bt full' and"
    echo " 'thread apply all bt' yourself."
    echo "======================================================"
    echo
    read -p "Press ENTER to continue..."
    echo
    # GDB must not stop the server for these signals: 'stop' sends SIGTERM and SIGCONT to shut it down, and
    # SIGPIPE is a broken connection that the server handles. The commands after 'run' are for a crash.
    WORLD_CMD="cd ${DATAPATH} && \
      gdb \
        -ex \"set logging file $GDB_LOG\" \
        -ex \"set debuginfod enabled on\" \
        -ex \"set logging overwrite on\" \
        -ex \"set logging enabled on\" \
        -ex \"set pagination off\" \
        -ex \"set confirm off\" \
        -ex \"set print pretty on\" \
        -ex \"set print object on\" \
        -ex \"handle SIGTERM SIGCONT SIGPIPE nostop noprint pass\" \
        -ex \"run\" \
        -ex \"bt full\" \
        -ex \"thread apply all bt\" \
        --args ./worldserver -c ../etc/worldserver.conf"
else
    # via acore.sh for auto-restart
    WORLD_CMD="${SERVER_ROOT}/acore.sh run-worldserver"
fi

##########################################################################################
# Start servers
##########################################################################################
start_tmux_session "$AUTHSERVER_SESSION" authserver "$AUTH_CMD"
start_tmux_session "$WORLDSERVER_SESSION" worldserver "$WORLD_CMD"

source "${ROOT_DIR}/script/menu.sh"
