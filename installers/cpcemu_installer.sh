#/bin/bash
toolname="cpcemu"
if [ `uname -m` == "x86_64" ]; then
    toolurl="https://cpc-emu.org/Release/2021-07-11/cpcemu-linux-x86_64-2.3.2.1.tar.gz"
elif [ `uname -m` == "i686" ]; then
    toolurl="https://cpc-emu.org/Release/2021-07-11/cpcemu-linux-x86-2.3.2.1.tar.gz"
else
    toolurl="https://cpc-emu.org/Release/2021-07-11/cpcemu-linux-arm-2.3.2.1.tar.gz"
fi
sudo apt -y install wget
../commonscripts/createshortcuts.sh $toolname
source ../commonscripts/makeopenchangetodir.sh /opt/linuxemus
sudo apt -y install wget
sudo apt -y install libsdl2-dev
wget -c $toolurl -O $toolname.tar.gz
tar zxvf $toolname.tar.gz
rm -rf $toolname
mv -f $toolname-2.3 $toolname
cd $toolname
mkdir SDCARD
chmod +x ./cpc464
mkdir -p ~/.CPCemu
cp cpcemu0.cfg ~/.CPCemu/cpcemu.cfg
