#/bin/bash
sudo apt -y install git cmake build-essential libgl1-mesa-dev libsdl2-dev libsdl2-image-dev libsdl2-ttf-dev libsdl2-gfx-dev 
sudo apt -y libopenal-dev libboost-all-dev libdirectfb-dev libst-dev mesa-utils xvfb x11vnc python3-pip
../commonscripts/createshortcuts.sh gpfootball
source ../commonscripts/makeopenchangetodir.sh /opt/linuxgames
git clone https://github.com/vi3itor/GameplayFootball.git gameplayfootball
cd gameplayfootball
cp -R data/. build
cd build
cmake ..
make -j$(nproc)