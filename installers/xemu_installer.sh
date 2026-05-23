#/bin/bash
toolname="xemu"
pwddir=$(pwd)
version="0.8.135"
arch=`uname -m`
$pwddir/../commonscripts/instalator.sh wget unzip
source ../commonscripts/makeopenchangetodir.sh /opt/appimages
wget https://github.com/xemu-project/xemu/releases/download/v${version}/xemu-${version}-${arch}.AppImage -O $toolname.AppImage
chmod +x $toolname.AppImage
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname
