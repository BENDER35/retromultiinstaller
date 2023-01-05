#/bin/bash
#CPCEC Emulator
../commonscripts/createshortcuts.sh cpcec
../commonscripts/createshortcuts.sh zxsec
../commonscripts/createshortcuts.sh csfec
source ../commonscripts/makeopenchangetodir.sh /opt/linuxemus
sudo apt install -y build-essential libsdl1.2-dev gcc wget
mkdir cpcec
cd cpcec
wget -c http://cngsoft.no-ip.org/cpcec-20220806.zip -O cpcec.zip
unzip -xuoL cpcec.zip
#rm cpcec.zip
echo "** Compiling cpcec, please wait... **"
gcc -DSDL2 -O2 -xc cpcec.c -lSDL2 -ocpcec.sh
echo "** Compiling zxsec, please wait... ***"
gcc -DSDL2 -O2 -xc zxsec.c -lSDL2 -ozxsec.sh
echo "** Compiling xrf, please wait... ***"
gcc -DSDL2 -O2 -xc xrf.c -lSDL2 -oxrf.sh
echo "** Compiling csfec, please wait... ***"
gcc -DSDL2 -O2 -xc csfec.c -lSDL2 -ocsfec.sh
chmod +x *.sh
