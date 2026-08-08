#!/bin/bash
pwddir=$(pwd)
tool="arcem"
$pwddir/../commonscripts/instalator.sh git build-essential make libsdl2-dev wget
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxemus/
$pwddir/../commonscripts/gitinstaller.sh https://github.com/ArcEm-emu/ArcEm ${tool}
cd ${tool}
make
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh ${tool}