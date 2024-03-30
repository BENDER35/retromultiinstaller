#/bin/bash
#CPCEC Emulator
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh build-essential libsdl1.2-dev libsdl2-dev gcc wget git
$pwddir/../commonscripts/createshortcuts.sh cpcec
$pwddir/../commonscripts/createshortcuts.sh zxsec
$pwddir/../commonscripts/createshortcuts.sh csfec
$pwddir/../commonscripts/createshortcuts.sh msxec
source ../commonscripts/makeopenchangetodir.sh /opt/linuxemus
$pwddir/../commonscripts/gitinstaller.sh https://github.com/cpcitor/cpcec
cd cpcec
for original in *; do mv $original `echo $original | tr '[:upper:]' '[:lower:]'`; done
echo "** Compiling cpcec, please wait... **"
gcc -DSDL2 -O2 -xc cpcec.c -lSDL2 -ocpcec
echo "** Compiling zxsec, please wait... ***"
gcc -DSDL2 -O2 -xc zxsec.c -lSDL2 -ozxsec
echo "** Compiling xrf, please wait... ***"
gcc -DSDL2 -O2 -xc xrf.c -lSDL2 -oxrf
echo "** Compiling csfec, please wait... ***"
gcc -DSDL2 -O2 -xc csfec.c -lSDL2 -ocsfec
echo "** Compiling msxec, please wait... ***"
gcc -DSDL2 -O2 -xc msxec.c -lSDL2 -omsxec
echo "** Compiling runec, please wait... ***"
gcc -DSDL2 -O2 -xc runec.c -lSDL2 -orunec
chmod +x !(*.*)
