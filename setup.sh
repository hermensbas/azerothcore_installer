#!/bin/bash

source "$(dirname -- "${BASH_SOURCE[0]}")/script/common.sh"

##########################################################################################
# add chmod rights
##########################################################################################
sudo chmod +x "${ROOT_DIR}"/script/*.sh


##########################################################################################
# add ~/.bash_wow to ~/.bashrc if not exist
##########################################################################################
if grep -q "bash_wow" ~/.bashrc 2>/dev/null
then
    echo "bash_wow exists";
else
    echo " " >> ~/.bashrc
    echo "if [ -f ~/.bash_wow ]; then" >> ~/.bashrc
    echo "  . ~/.bash_wow" >> ~/.bashrc
    echo "fi" >> ~/.bashrc
fi


##########################################################################################
# add variables to ~/.bash_wow (only the folders: the scripts read settings.env themselves)
##########################################################################################
echo "export ROOT_DIR=${ROOT_DIR@Q}" > ~/.bash_wow
echo "export SERVER_ROOT=${SERVER_ROOT@Q}" >> ~/.bash_wow
echo "export DATAPATH=${DATAPATH@Q}" >> ~/.bash_wow


##########################################################################################
#  add alias to ~/.bash_wow
##########################################################################################
echo "alias menu='${ROOT_DIR}/script/menu.sh'" >> ~/.bash_wow
echo "alias install='${ROOT_DIR}/script/1_source-install.sh'" >> ~/.bash_wow
echo "alias update='${ROOT_DIR}/script/2_source-update.sh'" >> ~/.bash_wow
echo "alias build='${ROOT_DIR}/script/3_server-build.sh'" >> ~/.bash_wow
echo "alias compile='${ROOT_DIR}/script/4_server-compile.sh'" >> ~/.bash_wow
echo "alias compile_debug='${ROOT_DIR}/script/4_server-compile.sh debug'" >> ~/.bash_wow
echo "alias config='${ROOT_DIR}/script/5_server-configure.sh'" >> ~/.bash_wow
echo "alias start='${ROOT_DIR}/script/6_server-start.sh'" >> ~/.bash_wow
echo "alias start_debug='${ROOT_DIR}/script/6_server-start.sh debug'" >> ~/.bash_wow
echo "alias stop='${ROOT_DIR}/script/7_server-stop.sh'" >> ~/.bash_wow
echo "alias wow='cd ${SERVER_ROOT};tmux attach -t ${WORLDSERVER_SESSION}'" >> ~/.bash_wow
echo "alias auth='cd ${SERVER_ROOT};tmux attach -t ${AUTHSERVER_SESSION}'" >> ~/.bash_wow


##########################################################################################
# tmux: mouse-wheel scrolling and a larger scrollback in the server consoles
# (only appended when missing, so re-running setup.sh doesn't duplicate lines)
##########################################################################################
touch ~/.tmux.conf
grep -qxF "set -g mouse on" ~/.tmux.conf || echo "set -g mouse on" >> ~/.tmux.conf
grep -qxF "set -g history-limit 50000" ~/.tmux.conf || echo "set -g history-limit 50000" >> ~/.tmux.conf
tmux source-file ~/.tmux.conf 2>/dev/null || true


##########################################################################################
# Print menu
##########################################################################################
echo " "
echo "###########################################################################################"
echo "## After first run TYPE 'source ~/.bashrc' !!!!!!!!"
source "${ROOT_DIR}/script/menu.sh"
echo "## After first run TYPE 'source ~/.bashrc' !!!!!!!!"
echo "###########################################################################################"
