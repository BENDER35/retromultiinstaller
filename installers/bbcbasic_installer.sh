#/bin/bash
../commonscripts/instalator.sh libsdl2-dev libsdl2-ttf-dev libsdl2-net-dev libsdl2-2.0-0 libsdl2-ttf-2.0-0 libsdl2-net-2.0-0 nasm build-essential
../commonscripts/createshortcuts.sh bbcbasic
source ../commonscripts/makeopenchangetodir.sh /opt/linuxemus
../commonscripts/gitinstaller.sh https://github.com/rtrussell/BBCSDL bbcbasic
cd bbcbasic/bin/linux
make
