#/bin/bash
sudo apt -y install wget
../commonscripts/createshortcuts.sh cpcemu
source ../commonscripts/makeopenchangetodir.sh /opt/linuxemus
sudo apt -y install wget
sudo apt -y install libsdl2-dev
if [ `uname -m` == "x86_64" ]; then
    wget -c https://cpc-emu.org/Release/2021-01-07/cpcemu-linux-x86_64-2.0.tar.gz -O cpcemu.tar.gz
elif [ `uname -m` == "i686" ]; then
    wget -c https://cpc-emu.org/cpcemu-linux-x86-1.7.tar.gz -O cpcemu.tar.gz
else
    wget -c https://cpc-emu.org/Release/2021-01-07/cpcemu-linux-arm-2.0.tar.gz -O cpcemu.tar.gz
fi
tar zxvf cpcemu.tar.gz
mv -f cpcemu-2.0 cpcemu
chmod +x cpc*6*
rm -f cpcemu.tar.gz
