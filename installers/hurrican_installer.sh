#/bin/bash
GAME=hurrican
../commonscripts/instalator.sh git wget build-essential cmake libsdl2-dev libsdl2-image-dev libsdl2-dev libsdl2-mixer-dev libepoxy-dev
../commonscripts/createshortcuts.sh $GAME
#sudo apt install libsdl1.2-dev
source ../commonscripts/makeopenchangetodir.sh /opt/linuxgames
../commonscripts/gitinstaller.sh --recurse-submodules https://github.com/HurricanGame/Hurrican.git
cd Hurrican/Hurrican
mkdir build && cd build
cmake -DCMAKE_BUILD_TYPE=Release ..
cmake --build .
mv hurrican ..