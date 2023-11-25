#/bin/bash
#CPCEC Emulator
../commonscripts/instalator.sh build-essential libsdl1.2-dev gcc wget git
../commonscripts/createshortcuts.sh cpcec
../commonscripts/createshortcuts.sh zxsec
../commonscripts/createshortcuts.sh csfec
source ../commonscripts/makeopenchangetodir.sh /opt/linuxemus
../commonscripts/gitinstaller.sh https://github.com/cpcitor/cpcec
cd cpcec
echo "** Compiling cpcec, please wait... **"
gcc -DSDL2 -O2 -xc cpcec.c -lSDL2 -ocpcec.sh
echo "** Compiling zxsec, please wait... ***"
gcc -DSDL2 -O2 -xc zxsec.c -lSDL2 -ozxsec.sh
echo "** Compiling xrf, please wait... ***"
gcc -DSDL2 -O2 -xc xrf.c -lSDL2 -oxrf.sh
echo "** Compiling csfec, please wait... ***"
gcc -DSDL2 -O2 -xc csfec.c -lSDL2 -ocsfec.sh
chmod +x *.sh
