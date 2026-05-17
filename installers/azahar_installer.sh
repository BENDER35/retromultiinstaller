#/bin/bash
pwddir=$(pwd)
utilname="azahar"
version="2125.1.2"
$pwddir/../commonscripts/instalator.sh wget
source ../commonscripts/makeopenchangetodir.sh /opt/appimages
wget -c https://github.com/azahar-emu/azahar/releases/download/$version/azahar.AppImage -O $utilname.AppImage
chmod +x $utilname.AppImage
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $utilname
