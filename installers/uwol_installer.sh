#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh libglu1-mesa-dev libglew-dev libvorbis-dev libsdl2-mixer-dev libsdl2-image-dev libogg-dev build-essential git freeglut3-dev
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxgames
$pwddir/../commonscripts/gitinstaller.sh https://github.com/AugustoRuiz/UWOL uwol
cd uwol
./makelinux.sh
mv UWOL uwol
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh uwol