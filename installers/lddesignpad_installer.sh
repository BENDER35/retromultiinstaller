#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget unzip
source $pwddir/../installers/ldrawpieces_installer.sh
wget -c https://sourceforge.net/projects/lddp/files/LDDP%20Windows%20Binaries/LDDP%202.x/LDDP%202.0.4/LDDP204.zip/download -O $LDRAWHOME/lddesignpad.zip
mkdir $LDRAWHOME/software/lddp
unzip -u $LDRAWHOME/lddesignpad.zip -d $LDRAWHOME/software/lddp
rm $LDRAWHOME/lddesignpad.zip
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh lddesignpad