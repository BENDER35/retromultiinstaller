#/bin/bash
../commonscripts/instalator.sh git
../commonscripts/createshortcuts.sh desktopcal
source ../commonscripts/makeopenchangetodir.sh /opt/webapps
../commonscripts/gitinstaller.sh https://github.com/hvianna/desktopCal.js desktopcal