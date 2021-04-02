#/bin/bash
../commonscripts/createshortcuts.sh virtualjaguar
source ../commonscripts/makeopenchangetodir.sh /opt/linuxemus
sudo apt -y install git qt5-qmake build-essential
git clone https://github.com/mirror/virtualjaguar
cd virtualjaguar
./configure
make
sudo make install