#/bin/bash
../commonscripts/instalator.sh git scons pkg-config libglfw3-dev libgtk-3-dev
../commonscripts/createshortcuts.sh goxel
source ../commonscripts/makeopenchangetodir.sh /opt/linuxutils
git clone https://github.com/guillaumechereau/goxel
cd goxel
make release