#/bin/bash
GAME=hurrican
../commonscripts/createshortcuts.sh $GAME
sudo apt install -y git wget build-essential cmake
sudo apt install -y libsdl2-dev libsdl2-image-dev libsdl2-dev libsdl2-mixer-dev libepoxy-dev
#sudo apt install libsdl1.2-dev
source ../commonscripts/makeopenchangetodir.sh /opt/linuxgames
git clone --recurse-submodules https://github.com/HurricanGame/Hurrican.git
cd Hurrican/Hurrican
mkdir build && cd build
cmake -DCMAKE_BUILD_TYPE=Release ..
cmake --build .
mv hurrican ..