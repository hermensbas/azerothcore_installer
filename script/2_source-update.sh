#!/bin/bash
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

confirm "This will update the source code."

##########################################################################################
# reset a source folder to the latest version of the branch in settings.env (also after a
# change of the repository or the branch)
##########################################################################################
update_repo() {
    local repo=$1 branch=$2 folder=$3
    [ -d "$folder/.git" ] || die "$folder is missing, type 'install' first"
    git -C "$folder" remote set-url origin "$repo" && \
        git -C "$folder" fetch --prune origin && \
        git -C "$folder" checkout -f -B "$branch" "origin/$branch" && \
        git -C "$folder" clean -fd || die "update $folder to $branch of $repo"
}

update_repo "${AC_WOTLK_REPO}" "${AC_WOTLK_REPO_BRANCH}" "${DOWNLOAD_ROOT}/azerothcore"
update_repo "${AC_MODE_PLAYER_BOTS_REPO}" "${AC_MODE_PLAYER_BOTS_REPO_BRANCH}" "${DOWNLOAD_ROOT}/modules/mod-playerbots"


##########################################################################################
# Remove the old modules mod-player-bot-level-brackets and mod-ah-bot: both are built into
# mod-playerbots now, and `build` would otherwise still compile the old copies next to it.
##########################################################################################
rm -rf "${DOWNLOAD_ROOT:?}/modules/mod-player-bot-level-brackets" "${DOWNLOAD_ROOT:?}/modules/mod-ah-bot"

echo "Executed... next: build"
