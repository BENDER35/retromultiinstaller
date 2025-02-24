#/bin/bash
toolname="freetube"
pwddir=$(pwd)
version="0.23.2"
if [ `uname -m` == "x86_64" ]; then
    arch="amd64"
elif [ $arch == "aarch64" ]; then
    arch="arm64"
elif [ $arch == "armv7l" ]; then
    arch="armv7l"
else
    exit ERRCODE "ERROR: Freetube does NOT support this architecture by the moment."
fi
$pwddir/../commonscripts/instalator.sh wget unzip
$pwddir/../commonscripts/createshortcuts.sh $toolname
source ../commonscripts/makeopenchangetodir.sh /opt/appimages
wget -c https://github.com/FreeTubeApp/FreeTube/releases/download/v${version}-beta/freetube-${version}-amd64.AppImage -O $toolname.AppImage
chmod +x $toolname.AppImage
