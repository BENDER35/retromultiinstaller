#/bin/bash
#https://www.linuxadictos.com/tanks-videojuego-clasico-linux.html
toolname="tanks"
toolurl="https://github.com/krystiankaluzny/Tanks"
setuppath="/opt/linuxgames"
../commonscripts/createshortcuts.sh $toolname
../commonscripts/instalator.sh git build-essential libsdl2-dev libsdl2-ttf-dev libsdl2-image-dev
source ../commonscripts/makeopenchangetodir.sh $setuppath
../commonscripts/gitinstaller.sh $toolurl $toolname
cd $toolname
make clean all
