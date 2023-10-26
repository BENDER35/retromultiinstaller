#/bin/bash
../commonscripts/instalator.sh git qt5-qmake build-essential
../commonscripts/createshortcuts.sh virtualjaguar
source ../commonscripts/makeopenchangetodir.sh /opt/linuxemus
git clone https://github.com/mirror/virtualjaguar
cd virtualjaguar
./configure
make
sudo make install