#/bin/bash
toolname="crosslib"
toolurl="https://github.com/Fabrizio-Caruso/CROSS-LIB"
setuppath="/opt/linuxemus"
../commonscripts/instalator.sh git python build-essential make ncurses-bin python openjdk-11-jre
../commonscripts/createshortcuts.sh $toolname
source ../commonscripts/makeopenchangetodir.sh $setuppath
../installers/z88_installer.sh
../commonscripts/gitinstaller.sh $toolurl $toolname