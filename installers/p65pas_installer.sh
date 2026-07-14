#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh git
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxemus
$pwddir/../commonscripts/gitinstaller.sh https://github.com/t-edson/P65Pas p65pas
chmod +x /opt/linuxemus/p65pas/P65Pas-linux
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh p65pas