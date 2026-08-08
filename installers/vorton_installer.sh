#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh libsdl1.2-dev libsdl-mixer1.2-dev libsdl-image1.2-dev build-essential
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxgames
#$pwddir/../commonscripts/gitinstaller.sh https://github.com/zerojay/vorton
$pwddir/../commonscripts/gitinstaller.sh https://github.com/cpcbegin/vorton
cd vorton
make -f Makefile.linux
sudo cp -u vorton.desktop /usr/share/applications