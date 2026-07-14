#!/bin/bash
pwddir=$(pwd)
$pwddir/../installers/wine_installer.sh
$pwddir/../installers/mscorefonts_installer.sh
$pwddir/../commonscripts/instalator.sh wget
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/winemus/winape
wget -c http://www.winape.net/download/WinAPE20B2.zip -O winape.zip
unzip -xu winape.zip
rm -f winape.zip
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh winape