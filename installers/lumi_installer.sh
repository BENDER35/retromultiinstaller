#/bin/bash
toolindex="lumi"
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget dirmngr ca-certificates software-properties-common gnupg gnupg2 apt-transport-https
if [ `uname -m` == "x86_64" ]; then
    downloadurl="https://github.com/Lumieducation/Lumi/releases/download/v0.10.0/Lumi-0.10.0.AppImage"
elif [ `uname -m` == "i686" ]; then
    downloadurl="https://github.com/Lumieducation/Lumi/releases/download/v0.10.0/Lumi-0.10.0.AppImage"
elif [[ `uname -m` =~ .*arm.* ]]; then
    downloadurl="https://github.com/Lumieducation/Lumi/releases/download/v0.10.0/Lumi-0.10.0-arm64.AppImage"
elif [ `uname -m` == "aarch64" ]; then
    downloadurl="https://github.com/Lumieducation/Lumi/releases/download/v0.10.0/Lumi-0.10.0-arm64.AppImage"
else
    $pwddir/../commonscripts/errorlast.sh "ERROR: $0 doesn't support this architecture by the moment."
    exit 1
fi
source ../commonscripts/makeopenchangetodir.sh /opt/appimages
wget -c $downloadurl -O $toolindex.AppImage
chmod +x $toolindex.AppImage
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh lumi