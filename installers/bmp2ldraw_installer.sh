#/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget unzip
$pwddir/../commonscripts/createshortcuts.sh bmp2ldraw
source $pwddir/../installers/ldrawpieces_installer.sh
wget -c https://www.dropbox.com/s/a82giwfiof15ld5/bmp2ldraw.zip?dl=1 -O $LDRAWHOME/bmp2ldraw.zip
unzip -u $LDRAWHOME/bmp2ldraw.zip -d $LDRAWHOME/software/
rm $LDRAWHOME/bmp2ldraw.zip
