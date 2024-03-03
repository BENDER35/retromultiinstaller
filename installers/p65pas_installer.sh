#/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh git
$pwddir/../commonscripts/createshortcuts.sh p65pas
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxemus
$pwddir/../commonscripts/gitinstaller.sh https://github.com/t-edson/P65Pas p65pas
chmod +x /opt/linuxemus/p65pas/P65Pas-linux