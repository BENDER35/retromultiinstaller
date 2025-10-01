#/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/appimages
wget -c https://github.com/upscayl/upscayl/releases/download/v2.5.1/upscayl-2.5.1-linux.AppImage -o upscayl.AppImage
chmod +x upscayl.AppImage
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh upscayl