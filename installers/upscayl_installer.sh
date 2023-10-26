#/bin/bash
../commonscripts/instalator.sh wget
../commonscripts/createshortcuts.sh upscayl
source ../commonscripts/makeopenchangetodir.sh /opt/appimages
wget -c https://github.com/upscayl/upscayl/releases/download/v2.5.1/upscayl-2.5.1-linux.AppImage -o upscayl.AppImage
chmod +x upscayl.AppImage