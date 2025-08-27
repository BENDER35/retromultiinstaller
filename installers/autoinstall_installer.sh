#/bin/bash
pwddir=$(pwd)
toolname="retromultiinstaller"
pathdest="/opt/linuxutils"
$pwddir/../commonscripts/instalator.sh git
$pwddir/../commonscripts/createshortcuts.sh $toolname
source $pwddir/../commonscripts/makeopenchangetodir.sh $pathdest
$pwddir/../commonscripts/gitinstaller.sh https://gitlab.com/cpcbegin/retromultiinstaller $toolname