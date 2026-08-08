#!/bin/bash
pwddir=$(pwd)
source $pwddir/../installers/ldrawpieces_installer.sh
echo ">>> Installing LD4DStudio..."
wget -c http://www.ld4dstudio.nl/action/download/LD4DStudio-1-2.rar -O $LDRAWHOME/ld4dstudio.rar
mkdir -p $LDRAWHOME/software/ld4dstudio
echo "unrar x -u $LDRAWHOME/ld4dstudio.rar $LDRAWHOME/software/ld4dstudio"
unrar x -u $LDRAWHOME/ld4dstudio.rar $LDRAWHOME/software/ld4dstudio
rm $LDRAWHOME/LD4DStudio.rar
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh ld4dstudio