#/bin/bash
../commonscripts/createshortcuts.sh goxel
source ../commonscripts/makeopenchangetodir.sh /opt/linuxutils
sudo apt -y install git scons pkg-config libglfw3-dev libgtk-3-dev
git clone https://github.com/guillaumechereau/goxel
cd goxel
make release