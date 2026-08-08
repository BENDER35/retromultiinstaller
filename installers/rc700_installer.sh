#!/bin/bash
pwddir=$(pwd)
toolindex="rc700"
toolpath="/opt/linuxemus/rc700"
toolurl="http://www.jbox.dk/rc702/rc700-src.zip"
$pwddir/../commonscripts/instalator.sh wget build-essential
source $pwddir/../commonscripts/makeopenchangetodir.sh $toolpath
wget -c http://www.jbox.dk/rc702/rc700-src.zip -O $toolindex.zip
unzip -xu $toolindex.zip
make
sudo cp -rp $toolpath/rc-logo.ico /usr/share/pixmaps
rm $toolindex.zip
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolindex