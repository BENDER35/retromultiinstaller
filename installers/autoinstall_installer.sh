#!/bin/bash
pwddir=$(pwd)
toolname="retromultiinstaller"
pathdest="/opt/linuxutils"
$pwddir/../commonscripts/instalator.sh git
source $pwddir/../commonscripts/makeopenchangetodir.sh $pathdest
$pwddir/../commonscripts/gitinstaller.sh https://gitlab.com/cpcbegin/retromultiinstaller $toolname
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname
