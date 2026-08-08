#!/bin/bash
pwddir=$(pwd)
tool="stuntcarremake"
$pwddir/../commonscripts/instalator.sh git build-essential make libsdl2-dev libglm-dev libopenal-dev libsdl2-ttf-dev
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxgames/
$pwddir/../commonscripts/gitinstaller.sh https://github.com/ptitSeb/stuntcarremake
cd ${tool}
make LINUX=1 SDL=2
#sudo make install
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh ${tool}
