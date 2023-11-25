#/bin/bash
toolname="gearcoleco"
toolurl="https://github.com/drhelius/Gearcoleco"
../commonscripts/instalator.sh git build-essential libsdl2-dev libglew-dev
../commonscripts/createshortcuts.sh gearcoleco
source ../commonscripts/makeopenchangetodir.sh /opt/linuxemus
../commonscripts/gitinstaller.sh $toolurl $toolname
cd $toolname
cd platforms/linux
make -j`nproc`