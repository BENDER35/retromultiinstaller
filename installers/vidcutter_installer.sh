#/bin/bash
../commonscripts/createshortcuts.sh vidcutter
source ../commonscripts/makeopenchangetodir.sh /opt/appimages
sudo apt install -y wget
wget -c https://github.com/ozmartian/vidcutter/releases/download/6.0.0/VidCutter-6.0.0-x64.AppImage
chmod +x VidCutter-6.0.0-x64.AppImage