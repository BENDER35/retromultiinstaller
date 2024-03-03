#/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh git
$pwddir/../commonscripts/createshortcuts.sh jslogo
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/webapps
$pwddir/../commonscripts/gitinstaller.sh https://github.com/inexorabletash/jslogo