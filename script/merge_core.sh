#!/bin/bash
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

confirm "This will merge the original azerothcore code into ${AC_WOTLK_REPO_BRANCH} in _download/."

##########################################################################################
# Try to merge from the original azerothcore into the branch of settings.env
##########################################################################################
CORE="${DOWNLOAD_ROOT}/azerothcore"
[ -d "${CORE}/.git" ] || die "source code is missing, type 'install' first"
git -C "$CORE" fetch origin && \
    git -C "$CORE" fetch upstream && \
    git -C "$CORE" checkout -f -B "${AC_WOTLK_REPO_BRANCH}" "origin/${AC_WOTLK_REPO_BRANCH}" || die "prepare the merge"
git -C "$CORE" merge upstream/master
echo " "

echo "###########################################################################################"
echo "## If (conflict) error just run 'update' again to restore the latest version of the branch"
echo "###########################################################################################"
