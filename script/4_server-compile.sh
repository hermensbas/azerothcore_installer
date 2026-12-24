#!/bin/bash
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

if [[ "$1" == "debug" ]]; then
    # No optimization, so that GDB shows the value of every variable. CMake puts the flags of the build
    # type (-O2) after CFLAGS and CXXFLAGS, so the -O0 has to replace those. The server is a lot slower.
    export CTYPE=RelWithDebInfo
    export CFLAGS="-g -DNDEBUG"
    export CXXFLAGS="-g -DNDEBUG"
    export CCUSTOMOPTIONS="-DCMAKE_C_FLAGS_RELWITHDEBINFO=-O0 -DCMAKE_CXX_FLAGS_RELWITHDEBINFO=-O0"
else
    export CTYPE=Release
fi

confirm "This will compile server."
[ -x "${SERVER_ROOT}/acore.sh" ] || die "the server folder is missing, type 'build' first"

##########################################################################################
# Compile the code
# https://github.com/azerothcore/azerothcore-wotlk/blob/master/apps/compiler/compiler.sh
# when module code changed there is no need for a full compile like below 'compile all'
# in that case 'compile build' is enough and much much faster
# https://www.azerothcore.org/wiki/linux-core-installation
##########################################################################################
export CTOOLS_BUILD=all

sudo "${SERVER_ROOT}/acore.sh" compiler clean && \
    sudo -E "${SERVER_ROOT}/acore.sh" compiler configure && \
        sudo -E "${SERVER_ROOT}/acore.sh" compiler compile
RESULT=$?


##########################################################################################
# set folder rights to current user (also when the compile failed)
##########################################################################################
sudo chown -R "$USER" "${ROOT_DIR}"

[ $RESULT -eq 0 ] || die "compile, see the first error above"
[ -x "${DATAPATH}/worldserver" ] && [ -x "${DATAPATH}/authserver" ] || die "compile: no server binaries"

echo "Executed... next: config"
