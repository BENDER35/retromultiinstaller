#/bin/bash
sudo apt -y install wget
../commonscripts/createshortcuts.sh cpcemu
source ../commonscripts/makeopenchangetodir.sh /opt/linuxemus
sudo apt -y install wget
sudo apt -y install libsdl2-dev
if [ `uname -m` == "x86_64" ]; then
    wget -c https://cpc-emu.org/Release/2021-03-14/cpcemu-linux-x86_64-2.2.tar.gz -O cpcemu.tar.gz
elif [ `uname -m` == "i686" ]; then
    wget -c https://cpc-emu.org/Release/2021-03-14/cpcemu-linux-x86-2.2.tar.gz -O cpcemu.tar.gz
else
    wget -c https://cpc-emu.org/Release/2021-03-14/cpcemu-linux-arm-2.2.tar.gz -O cpcemu.tar.gz
fi
tar zxvf cpcemu.tar.gz
rm -rf cpcemu
mv -f cpcemu-2.2 cpcemu
chmod +x cpc*6*
rm -f cpcemu.tar.gz
