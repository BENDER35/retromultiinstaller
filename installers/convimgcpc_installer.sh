#!/bin/bash
../commonscripts/instalator.sh wget wine winetricks
pwddir=$(pwd)
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/winemus/convimgcpc
winetricks mfc42
wget -c https://www.amstrad.es/v5.4/downloads/convimgcpc.zip -O convimgcpc.zip
unzip -xu convimgcpc.zip
rm -f convimgcpc.zip
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh convimgcpc