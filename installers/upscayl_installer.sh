#/bin/bash
../commonscripts/createshortcuts.sh upscayl
source ../commonscripts/makeopenchangetodir.sh /opt/appimages
sudo apt install -y wget
wget -c https://github.com/upscayl/upscayl/releases/download/v2.5.1/upscayl-2.5.1-linux.AppImage -o upscayl.AppImage
chmod +x upscayl.AppImage