#!/bin/bash
emulator="m2000"
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh git git build-essential liballegro5-dev
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxemus
$pwddir/../commonscripts/gitinstaller.sh https://github.com/p2000t/M2000 $emulator
cd $emulator
make allegro
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $emulator