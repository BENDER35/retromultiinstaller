#/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh git
$pwddir/../commonscripts/createshortcuts.sh eamswordconv
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/webapps
$pwddir/../commonscripts/gitinstaller.sh https://gitlab.com/cpcbegin/easiamsword2html eamswordconv