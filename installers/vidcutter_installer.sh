#/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/appimages
wget -c https://www.videohelp.com/download/VidCutter-6.0.0-x64.AppImage?r=rCkPvMslHZv -O VidCutter.AppImage
chmod +x VidCutter.AppImage
sudo apt install -y dirmngr ca-certificates software-properties-common gnupg gnupg2 apt-transport-https
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh vidcutter