#/bin/bash
pwddir=$(pwd)
source $pwddir/../installers/ldrawpieces_installer.sh
wget -c http://www.melkert.net/action/download/LDCad-1-6d-Linux.tar.bz2 -O $LDRAWHOME/ldcad.tar.bz2
tar -xjvf $LDRAWHOME/ldcad.tar.bz2 -C $LDRAWHOME/software
mv $LDRAWHOME/software/LDCad-1-6d-Linux $LDRAWHOME/software/ldcad
rm $LDRAWHOME/ldcad.tar.bz2
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh ldcad