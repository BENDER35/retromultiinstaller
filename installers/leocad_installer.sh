#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh git libqt4-dev zlib1g-dev build-essential
source $pwddir/../installers/ldrawpieces_installer.sh
$pwddir/../commonscripts/gitinstaller.sh https://github.com/leozide/leocad/
cd leocad
qmake leocad.pro
make
sudo make install
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh leocadtente
$pwddir/../commonscripts/createshortcuts.sh leocadlego
$pwddir/../commonscripts/createshortcuts.sh leocadexincastillos