#/bin/bash
#CPCEC Emulator
../commonscripts/createshortcuts.sh cpcec
../commonscripts/createshortcuts.sh zxsec
source ../commonscripts/makeopenchangetodir.sh /opt/linuxemus
sudo apt install -y build-essential libsdl1.2-dev gcc wget
mkdir cpcec
cd cpcec
wget -c http://cngsoft.no-ip.org/cpcec-20201215.zip
unzip -xuL cpcec-20201215.zip
rm cpcec-20201215.zip
echo "** Compiling cpcec, please wait... **"
gcc -DSDL2 -O2 -xc cpcec.c -lSDL2 -ocpcec.sh
echo "** Compiling zxsec, please wait... ***"
gcc -DSDL2 -O2 -xc zxsec.c -lSDL2 -ozxsec.sh
echo "** Compiling xrf, please wait... ***"
gcc -DSDL2 -O2 -xc xrf.c -lSDL2 -oxrf.sh
chmod +x *.sh