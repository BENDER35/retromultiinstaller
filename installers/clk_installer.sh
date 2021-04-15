#/bin/bash
toolindex="clk"
#toolpath="/opt/linuxemus"
toolurl="https://github.com/TomHarte/CLK"
#source ../commonscripts/makeopenchangetodir.sh $toolpath
../commonscripts/createshortcuts.sh $toolindex
sudo apt install -y git build-essential scons libsdl2-dev zlib1g-dev libopengl-dev mesa-utils
git clone $toolurl $toolindex
cd $toolindex
cd OSBindings/SDL
scons
sudo cp -u clksignal /usr/local/bin
sudo mkdir -p /usr/local/share/CLK
sudo cp -r ../../ROMImages/* /usr/local/share/CLK/