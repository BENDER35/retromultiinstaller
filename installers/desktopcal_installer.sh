#/bin/bash
../commonscripts/createshortcuts.sh desktopcal
source ../commonscripts/makeopenchangetodir.sh /opt/webapps
sudo apt -y install git
git clone https://github.com/hvianna/desktopCal.js desktopcal