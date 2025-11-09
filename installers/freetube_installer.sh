#/bin/bash
toolname="freetube"
pwddir=$(pwd)
version="0.23.12"
if [ `uname -m` == "x86_64" ]; then
    arch="amd64"
elif [ `uname -m` == "aarch64" ]; then
    arch="arm64"
elif [ `uname -m` == "armv7l" ]; then
    arch="armv7l"
else
    $pwddir/../commonscripts/errorlast.sh "ERROR: Freetube does NOT support this architecture by the moment."
    exit 1
fi
$pwddir/../commonscripts/instalator.sh wget unzip
source ../commonscripts/makeopenchangetodir.sh /opt/appimages
#https://github.com/FreeTubeApp/FreeTube/releases/download/v0.23.9-beta/freetube-0.23.9-beta-amd64.AppImage
wget https://github.com/FreeTubeApp/FreeTube/releases/download/v${version}-beta/freetube-${version}-beta-${arch}.AppImage -O $toolname.AppImage
chmod +x $toolname.AppImage
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname
