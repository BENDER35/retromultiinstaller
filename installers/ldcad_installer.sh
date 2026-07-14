#!/bin/bash
pwddir=$(pwd)
version="1-7-Beta-2"
tool="ldcad"
source $pwddir/../installers/ldrawpieces_installer.sh
cd $LDRAWHOME/software
$pwddir/../commonscripts/gitinstaller.sh https://gitlab.com/cpcbegin/ldcadtente ${tool}
wget -c http://www.melkert.net/action/download/LDCad-${version}-Linux.tar.bz2 -O ${tool}.tar.bz2
tar -xjvf ${tool}.tar.bz2 -C $LDRAWHOME/software/${tool} --strip-components=1
#tar -xzf archivo.tar.gz --transform 's/^uno/dos/' -C dos/
#mv -f $LDRAWHOME/software/LDCad-${version}-Linux $LDRAWHOME/software/${tool}
#rm -f $LDRAWHOME/${tool}.tar.bz2
#configfiles="ldcadtente"
#cd $LDRAWHOME/software/
#wget https://gitlab.com/cpcbegin/ldcadtente/-/archive/main/ldcadtente-main.zip -O ${configfiles}.zip
#unzip -xu ${configfiles}.zip
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh ${tool}