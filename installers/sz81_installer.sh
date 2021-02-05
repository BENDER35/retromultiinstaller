#/bin/bash
../commonscripts/createshortcuts.sh sz81
source ../commonscripts/makeopenchangetodir.sh /opt/linuxemus
sudo apt install -y git build-essential make libsdl2-dev
git clone https://github.com/chris-y/sz81 sz81
mv sz81/sz81/* sz81
cd sz81
rmdir sz81
make clean
make
mkdir $HOME/.sz81