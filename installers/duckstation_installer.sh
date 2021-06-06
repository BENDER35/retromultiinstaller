#/bin/bash
toolname="duckstation"
toolurl="https://github.com/stenzek/duckstation/releases/download/latest/duckstation-qt-x64.AppImage"
pathdest="/opt/appimages"
../commonscripts/createshortcuts.sh $toolname
source ../commonscripts/makeopenchangetodir.sh $pathdest
sudo apt install -y wget
wget -c $toolurl
chmod +x duckstation-qt-x64.AppImage