#/bin/bash
pwddir=$(pwd)
utilname="cadence"
version="0.2a"
$pwddir/../commonscripts/instalator.sh wget
source ../commonscripts/makeopenchangetodir.sh /opt/appimages
wget -c https://abalore.com/proyectos/Cadence/Cadence-$version-x86_64.AppImage -O $utilname.AppImage
chmod +x $utilname.AppImage
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $utilname
