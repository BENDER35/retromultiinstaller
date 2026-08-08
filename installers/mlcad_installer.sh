#!/bin/bash
pwddir=$(pwd)
source $pwddir/../installers/ldrawpieces_installer.sh
wget -c http://mlcad.lm-software.com/MLCad_V3.40.zip -O $LDRAWHOME/mlcad.zip
unzip -u $LDRAWHOME/mlcad.zip -d $LDRAWHOME/software/
rm $LDRAWHOME/mlcad.zip
mkdir -p $LDRAWHOME/software/regs
cp -rp $pwddir/../shotcuts/$LDRAWHOME/software/regs/mlcad*.reg $LDRAWHOME/software/regs
mkdir -p $LDRAWHOME/software/linuxscripts
cp -rp $pwddir/../shotcuts$LDRAWHOME/software/linuxscripts/mlcad*.sh $LDRAWHOME/software/linuxscripts
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh mlcadtente
$pwddir/../commonscripts/createshortcuts.sh mlcadlego
$pwddir/../commonscripts/createshortcuts.sh mlcadexincastillos