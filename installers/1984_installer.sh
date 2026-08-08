#!/bin/bash
pwddir=$(pwd)
utilname="1984"
$pwddir/../commonscripts/instalator.sh git build-essential libsdl3-dev autoconf automake pkg-config make
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxemus
$pwddir/../commonscripts/gitinstaller.sh https://github.com/salvogendut/1984 $utilname
cd $utilname
autoreconf -iv
./configure
make
sudo make install
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $utilname
