#!/bin/bash
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

confirm "This will delete _server/ and build it again from the source code."

##########################################################################################
# Check everything that is needed before the old server folder is deleted
##########################################################################################
require_server_stopped
[ -d "${DOWNLOAD_ROOT}/azerothcore" ] && [ -d "${DOWNLOAD_ROOT}/modules" ] || \
    die "source code is missing, type 'install' first"
unzip -tqq "${ROOT_DIR}/_data/data.zip" > /dev/null || \
    die "_data/data.zip is missing or damaged: delete it and type 'install'"


##########################################################################################
# mmaps: the server refuses tiles of another version than MMAP_VERSION of the core. The
# client-data release only has stock tiles, so keep mmaps generated for this core.
##########################################################################################
MMAPS_KEPT="${ROOT_DIR}/_data/mmaps_generated"
MMAP_VERSION="$(sed -n 's/^#define MMAP_VERSION \([0-9]*\).*/\1/p' \
    "${DOWNLOAD_ROOT}/azerothcore/src/common/Collision/Maps/MapDefines.h")"

# version in the header of the first tile in a folder
mmaps_version() {
    local tile
    tile="$(find "$1" -maxdepth 1 -name '*.mmtile' -print -quit 2>/dev/null)"
    [ -n "$tile" ] && od -An -tu4 -j8 -N4 "$tile" | tr -d ' '
}

if [ -n "$MMAP_VERSION" ] && [ "$(mmaps_version "${DATAPATH}/mmaps")" == "$MMAP_VERSION" ]; then
    sudo rm -rf "${ROOT_DIR:?}/_data/mmaps_generated"
    sudo mv "${DATAPATH}/mmaps" "$MMAPS_KEPT" || die "keep the mmaps"
fi


##########################################################################################
# Rebuild server folder based on downloaded source codes
##########################################################################################
sudo rm -rf "${ROOT_DIR:?}/_server"
mkdir -p "${ROOT_DIR}/_server" && \
    cp -r "${DOWNLOAD_ROOT}/azerothcore" "${ROOT_DIR}/_server" && \
        cp -r "${DOWNLOAD_ROOT}/modules" "${SERVER_ROOT}" || die "copy the source code"


##########################################################################################
# Copy client-data into server folder (instead of ./acore.sh client-data)
##########################################################################################
mkdir -p "${DATAPATH}" && \
    unzip -q "${ROOT_DIR}/_data/data.zip" -d "${DATAPATH}" || die "unpack client-data"

if [ "$(mmaps_version "$MMAPS_KEPT")" == "$MMAP_VERSION" ] && [ -n "$MMAP_VERSION" ]; then
    rm -rf "${DATAPATH:?}/mmaps"
    sudo mv "$MMAPS_KEPT" "${DATAPATH}/mmaps" || die "put the mmaps back"
    echo "Kept the generated mmaps (version ${MMAP_VERSION})."
fi


##########################################################################################
# set folder rights to current user
##########################################################################################
sudo chown -R "$USER" "${ROOT_DIR}"


if [ -n "$MMAP_VERSION" ] && [ "$(mmaps_version "${DATAPATH}/mmaps")" != "$MMAP_VERSION" ]; then
    echo "###########################################################################################"
    echo "## The client-data mmaps are version $(mmaps_version "${DATAPATH}/mmaps"), this core needs version ${MMAP_VERSION}."
    echo "## The server refuses them and bots cannot find a path. After 'compile', generate them:"
    echo "## see 'MMaps for playerbots' in readme.md"
    echo "###########################################################################################"
fi

echo "Executed... next: compile"
