#/bin/bash
toolname="es-de"
pwddir=$(pwd)
version="0.23.13"
if [ `uname -m` == "x86_64" ]; then
    url="https://gitlab.com/es-de/emulationstation-de/-/package_files/246875981/download"
elif [ `uname -m` == "aarch64" ]; then
    url="https://gitlab.com/es-de/emulationstation-de/-/package_files/248914983/download"
else
    $pwddir/../commonscripts/errorlast.sh "ERROR: EmulationStation Desktop Edition does NOT support this architecture by the moment."
    exit 1
fi
$pwddir/../commonscripts/instalator.sh wget unzip
source ../commonscripts/makeopenchangetodir.sh /opt/appimages
wget $url -O $toolname.AppImage
chmod +x $toolname.AppImage
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname
