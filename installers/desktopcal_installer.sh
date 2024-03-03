#/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh git
$pwddir/../commonscripts/createshortcuts.sh desktopcal
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/webapps
$pwddir/../commonscripts/gitinstaller.sh https://github.com/hvianna/desktopCal.js desktopcal