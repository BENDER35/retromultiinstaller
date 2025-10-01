#/bin/bash
pwddir=$(pwd)
toolname="duckstation"
toolurl="https://github.com/stenzek/duckstation/releases/download/latest/duckstation-qt-x64.AppImage"
pathdest="/opt/appimages"
$pwddir/../commonscripts/instalator.sh wget
source $pwddir/../commonscripts/makeopenchangetodir.sh $pathdest
wget -c $toolurl
chmod +x duckstation-qt-x64.AppImage
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname