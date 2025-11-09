#/bin/bash
toolname="friction"
pwddir=$(pwd)
version="0.9.6.1"
if [ `uname -m` == "x86_64" ]; then
    arch="x86_64"
else
    $pwddir/../commonscripts/errorlast.sh "ERROR: Friction graphics does NOT support this architecture by the moment."
    exit 1
fi
$pwddir/../commonscripts/instalator.sh wget unzip
source ../commonscripts/makeopenchangetodir.sh /opt/appimages
wget https://github.com/friction2d/friction/releases/download/v${version}/Friction-${version}-${arch}.AppImage -O $toolname.AppImage
chmod +x $toolname.AppImage
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname
