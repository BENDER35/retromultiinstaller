#/bin/bash
echo ">>> Installing UWOL Quest of Money..."
../commonscripts/createshortcuts.sh uwol
../commonscripts/instalator.sh libglu1-mesa-dev libglew-dev libvorbis-dev libsdl2-mixer-dev libsdl2-image-dev libogg-dev build-essential git freeglut3-dev
source ../commonscripts/makeopenchangetodir.sh /opt/linuxgames
../commonscripts/gitinstaller.sh https://github.com/AugustoRuiz/UWOL uwol
cd uwol
./makelinux.sh
mv UWOL uwol
