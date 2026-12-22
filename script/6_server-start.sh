#!/bin/bash
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

[ -x "${DATAPATH}/worldserver" ] || die "the server is not compiled, type 'compile' first"
[ -f "${SERVER_ROOT}/env/dist/etc/worldserver.conf" ] || die "the server is not configured, type 'config' first"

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
# Check debug toggle
##########################################################################################
DEBUG_MODE=0
if [[ "$1" == "debug" ]]; then
    DEBUG_MODE=1
fi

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

    #  via GDB with RelWithDebInfo or Debug build (debuginfod downloads missing symbols real-time)
    echo
    echo "======================================================"
    echo " WORLD SERVER DEBUG MODE (GDB)"
    echo "------------------------------------------------------"
    echo " When a crash happens, type the following in GDB:"
    echo
    echo "   bt full"
    echo "   thread apply all bt"
    echo "   set logging off"
    echo "   quit"
    echo
    echo " Crash log will be saved to:"
    echo "   $GDB_LOG"
    echo "======================================================"
    echo
    read -p "Press ENTER to continue..."
    echo
    # SIGTERM goes to the server, so that 'stop' can shut it down
    WORLD_CMD="cd ${DATAPATH} && \
      gdb \
        -ex \"set logging file $GDB_LOG\" \
        -ex \"set debuginfod enabled on\" \
        -ex \"set logging overwrite on\" \
        -ex \"set logging on\" \
        -ex \"set pagination off\" \
        -ex \"set confirm off\" \
        -ex \"set print pretty on\" \
        -ex \"set print object on\" \
        -ex \"handle SIGTERM nostop noprint pass\" \
        -ex \"run\" \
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
