#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh git
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/webapps
$pwddir/../commonscripts/gitinstaller.sh https://gitlab.com/cpcbegin/easiamsword2html eamswordconv
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh eamswordconv
