#!/bin/bash
pwddir=$(pwd)
software="specide"
$pwddir/../commonscripts/instalator.sh git build-essential libboost-all-dev libsfml-dev cmake zlib1g-dev xorg-dev libudev-dev libopenal-dev libvorbis-dev libflac-dev
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxemus/
$pwddir/../commonscripts/gitinstaller.sh https://github.com/MartianGirl/SpecIde.git $software
cd $software
./build.sh
$pwddir/../commonscripts/createshortcuts.sh $software
mkdir -p $HOME/.SpecIde/roms