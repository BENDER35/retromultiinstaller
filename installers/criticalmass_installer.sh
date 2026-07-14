#!/bin/bash
pwddir=$(pwd)
tool="criticalmass"
$pwddir/../commonscripts/instalator.sh $tool
#$pwddir/../commonscripts/instalator.sh p7zip build-essential libglm-dev libsdl2-dev libsdl2-image-dev libsdl2-mixer-dev
#source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxgames
#$pwddir/../commonscripts/gitinstaller.sh https://github.com/mooflu/critter $tool
##$pwddir/../commonscripts/instalator.sh $tool
#cd $tool
#sudo chmod +x ./build.sh
#./scripts/build-linux-no-oem.sh
#cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $tool