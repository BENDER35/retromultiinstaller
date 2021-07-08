#/bin/bash
toolname="sqlyog"
toolurl="hhttps://s3.amazonaws.com/SQLyog_Community/SQLyog+13.1.5/SQLyog-13.1.5-0.x86Community.exe"
../installers/wine_installer.sh
sudo apt -y install wget
../commonscripts/createshortcuts.sh $toolname
source ../commonscripts/makeopenchangetodir.sh $pathdest
wget $toolurl -O $toolname.exe
wine ./$toolname.exe