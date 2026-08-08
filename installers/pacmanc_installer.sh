#!/bin/bash
GAME="pacmanc"
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh git wget build-essential mesa-common-dev libx11-dev libasound2-dev
#source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxgames
$pwddir/../commonscripts/gitinstaller.sh https://github.com/cpcbegin/pacman.c $GAME
cd $GAME
mkdir build
cd build
cmake ..
cmake --build .
sudo mv pacman /usr/local/bin/pacmanc
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $GAME