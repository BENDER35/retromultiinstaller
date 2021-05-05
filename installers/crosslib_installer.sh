#/bin/bash
toolname="crosslib"
toolurl="https://github.com/Fabrizio-Caruso/CROSS-LIB"
setuppath="/opt/linuxemus"
../commonscripts/createshortcuts.sh $toolname
source ../commonscripts/makeopenchangetodir.sh $setuppath
../installers/z88_installer.sh
sudo apt install -y git python build-essential make ncurses-bin python
sudo apt install -y  openjdk-11-jre
git clone $toolurl $toolname