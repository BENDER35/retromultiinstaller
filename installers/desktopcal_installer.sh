#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh git
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/webapps
$pwddir/../commonscripts/gitinstaller.sh https://github.com/hvianna/desktopCal.js desktopcal
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh desktopcal