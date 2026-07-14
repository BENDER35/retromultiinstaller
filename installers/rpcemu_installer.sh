#!/bin/bash
pwddir=$(pwd)
tool="rpcemu"
url="https://www.marutan.net/rpcemu/cgi/download.php?sFName=0.9.5/rpcemu-0.9.5.tar.gz"
$pwddir/../commonscripts/instalator.sh wget build-essential qtbase5-dev qtmultimedia5-dev libqt5multimedia5-plugins awk
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxemus/
wget $url -O ${tool}.tar.gz
tar -zxvf ${tool}.tar.gz
mv -f rpcemu-0.9.5 ${tool}
cd ${tool}/src/qt5
awk '{if($0=="CONFIG += debug_and_release") print "CONFIG += debug_and_release dynarec"; else print $0}' rpcemu.pro > rpcemu.pro.tmp && mv rpcemu.pro.tmp rpcemu.pro
./buildit.sh
make
rm -f ${tool}.tar.gz
cd ../../roms
osfile="riscos.zip"
wget http://rolf.yuss.org/~aaront/riscos3_71.zip -O ${osfile}
unzip -xu ${osfile}
rm -f ${osfile}
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh ${tool}