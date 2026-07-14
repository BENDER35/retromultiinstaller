#!/bin/bash
pwddir=$(pwd)
toolname="basinc"
$pwddir/../installers/wine_installer.sh
$pwddir/../commonscripts/instalator.sh wget
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/winemus/$toolname
wget -c https://arda.kisafilm.org/fish/BasinC180Portable.zip -O $toolname.zip
unzip -xu $toolname.zip
rm -f $toolname.zip
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname
