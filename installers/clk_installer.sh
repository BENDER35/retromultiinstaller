#!/bin/bash
pwddir=$(pwd)
toolindex="clk"
toolurl="https://github.com/TomHarte/CLK"
$pwddir/../commonscripts/instalator.sh git build-essential scons libsdl2-dev zlib1g-dev libopengl-dev mesa-utils
$pwddir/../commonscripts/gitinstaller.sh $toolurl $toolindex
cd $toolindex
cd OSBindings/SDL
scons
sudo cp -u clksignal /usr/local/bin
sudo mkdir -p /usr/local/share/CLK
sudo cp -r ../../ROMImages/* /usr/local/share/CLK/
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolindex