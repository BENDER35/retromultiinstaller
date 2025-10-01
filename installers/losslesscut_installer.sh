#/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/appimages
wget -c https://github.com/mifi/lossless-cut/releases/download/v3.55.2/LosslessCut-linux-x86_64.AppImage -O LosslessCut.AppImage
chmod +x LosslessCut.AppImage
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh losslesscut