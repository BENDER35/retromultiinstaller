#/bin/bash
toolname="edconv"
pwddir=$(pwd)
version="1.4.3"
if [ `uname -m` == "x86_64" ]; then
    arch="x86_64"
elif [ `uname -m` == "aarch64" ]; then
    arch="arm64"
else
    $pwddir/../commonscripts/errorlast.sh "ERROR: Edconv does NOT support this architecture by the moment."
    exit 1
fi
$pwddir/../commonscripts/instalator.sh wget unzip ffmpeg
source ../commonscripts/makeopenchangetodir.sh /opt/appimages
wget https://github.com/edneyosf/Edconv/releases/download/${version}/Edconv-${version}-${arch}.AppImage -O $toolname.AppImage
chmod +x $toolname.AppImage
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname
