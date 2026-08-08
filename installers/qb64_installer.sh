#!/bin/bash
pwddir=$(pwd)
toolname="qb64"
$pwddir/../commonscripts/instalator.sh git build-essential g++ libglu1-mesa-dev
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxutils
$pwddir/../commonscripts/gitinstaller.sh https://github.com/QB64Team/qb64 ${toolname}
cd ${toolname}
./setup_lnx.sh
rm -f $HOME/.local/share/applications/qb64.desktop
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh ${toolname}