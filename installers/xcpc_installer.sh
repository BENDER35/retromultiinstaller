#!/bin/bash
pwddir=$(pwd)
toolname="xcpc"
toolurl="https://gitlab.com/ponceto/xcpc-emulator"
setuppath="/opt/linuxemus"
$pwddir/../commonscripts/instalator.sh git build-essential xorg-dev libgtk-3-dev zlib1g-dev libbz2-dev libzip-dev libepoxy-dev autoconf automake libtool autoconf-archive libmotif-dev
source $pwddir/../commonscripts/makeopenchangetodir.sh $setuppath
$pwddir/../commonscripts/gitinstaller.sh $toolurl $toolname "-b release"
cd $toolname
autoreconf -v -i -f
./configure --prefix=$setuppath/$toolname
make -j$(nproc)
make install
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname