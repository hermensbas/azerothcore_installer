#!/bin/bash

read -p "This will update the source code. Are you sure? (Y)es/(N)o: " -n 1 -r
echo " ";
if [[ $REPLY =~ ^[Yy]$ ]];
then

    ##########################################################################################
    # reset azerothcore to latest branch
    ##########################################################################################
    git -C ${ROOT_DIR}/_download/azerothcore fetch origin
    git -C ${ROOT_DIR}/_download/azerothcore clean -fd
    git -C ${ROOT_DIR}/_download/azerothcore reset --hard origin/${AC_WOTLK_REPO_BRANCH}   


    ##########################################################################################
    # reset mod-playerbots to latest branch
    ##########################################################################################
    git -C ${ROOT_DIR}/_download/modules/mod-playerbots fetch origin
    git -C ${ROOT_DIR}/_download/modules/mod-playerbots clean -fd
    git -C ${ROOT_DIR}/_download/modules/mod-playerbots reset --hard origin/${AC_MODE_PLAYER_BOTS_REPO_BRANCH}


    ##########################################################################################
    # reset mod-ah-bot to latest branch
    ##########################################################################################
    git -C ${ROOT_DIR}/_download/modules/mod-ah-bot fetch origin
    git -C ${ROOT_DIR}/_download/modules/mod-ah-bot clean -fd
    git -C ${ROOT_DIR}/_download/modules/mod-ah-bot reset --hard origin/${AC_MODE_AHBOT_REPO_BRANCH}

    ##########################################################################################
    # Remove the old mod-player-bot-level-brackets module: level brackets are built into
    # mod-playerbots now, and `build` would otherwise still compile the old copy next to it.
    ##########################################################################################
    rm -rf ${ROOT_DIR}/_download/modules/mod-player-bot-level-brackets

    echo "Executed..."

fi
