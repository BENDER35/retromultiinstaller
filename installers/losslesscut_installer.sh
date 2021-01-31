#/bin/bash
../commonscripts/createshortcuts.sh losslesscut
source ../commonscripts/makeopenchangetodir.sh /opt/appimages
sudo apt install -y wget
wget -c https://github.com/mifi/lossless-cut/releases/download/v3.23.8/LosslessCut-linux.AppImage
chmod +x LosslessCut-linux.AppImage