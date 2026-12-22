#!/bin/bash
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

confirm "This will install the source code."

##########################################################################################
# General dependencies
##########################################################################################
sudo apt update && \
    sudo apt full-upgrade -y && \
        sudo apt-get install -y \
            btop \
            curl \
            git \
            locate \
            nano \
            ncdu \
            net-tools \
            software-properties-common \
            sudo \
            tmux \
            unzip \
    || die "general dependencies"

##########################################################################################
# Install core dependencies (https://www.azerothcore.org/wiki/linux-requirements)
##########################################################################################
sudo apt-get install -y \
        git \
        cmake \
        make \
        gcc \
        g++ \
        clang \
        libmysqlclient-dev \
        libssl-dev \
        libbz2-dev \
        libreadline-dev \
        libncurses-dev \
        mysql-server \
        gdb \
        libboost-all-dev \
    || die "core dependencies"


##########################################################################################
# Clone azerothcore (playerbot fork) and the modules
##########################################################################################
clone_repo() {
    local repo=$1 branch=$2 folder=$3
    git config --global --get-all safe.directory | grep -qxF "$folder" || \
        git config --global --add safe.directory "$folder"
    git clone "$repo" --branch="$branch" "$folder" || die "clone $repo ($branch)"
}

sudo rm -rf "${ROOT_DIR:?}/_download"
clone_repo "${AC_WOTLK_REPO}" "${AC_WOTLK_REPO_BRANCH}" "${DOWNLOAD_ROOT}/azerothcore"
clone_repo "${AC_MODE_PLAYER_BOTS_REPO}" "${AC_MODE_PLAYER_BOTS_REPO_BRANCH}" "${DOWNLOAD_ROOT}/modules/mod-playerbots"
clone_repo "${AC_MODE_AHBOT_REPO}" "${AC_MODE_AHBOT_REPO_BRANCH}" "${DOWNLOAD_ROOT}/modules/mod-ah-bot"


##########################################################################################
# set azerothcore playerbot fork upstream with original azerothcore
##########################################################################################
git -C "${DOWNLOAD_ROOT}/azerothcore" remote add upstream https://github.com/azerothcore/azerothcore-wotlk.git


##########################################################################################
# Download client-data (only if missing, or if AC_CLIENT_DATA points to another release
# than the one downloaded before; the URL is remembered in _data/data.url)
##########################################################################################
DATA="${ROOT_DIR}/_data"
if ! [ -f "${DATA}/data.zip" ] || [ "$(cat "${DATA}/data.url" 2>/dev/null)" != "${AC_CLIENT_DATA}" ]; then
    mkdir -p "${DATA}"
    # a download that stops halfway must not replace data.zip
    curl -fL "${AC_CLIENT_DATA}" --output "${DATA}/data.zip.part" || die "download client-data"
    mv -f "${DATA}/data.zip.part" "${DATA}/data.zip" || die "store client-data"
    echo "${AC_CLIENT_DATA}" > "${DATA}/data.url"
fi

echo "Executed... next: build"
