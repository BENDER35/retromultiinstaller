#!/bin/bash
pwddir=$(pwd)
toolname="fbneo"
$pwddir/../commonscripts/instalator.sh build-essential git cmake  libsdl2-dev libsdl2-image-dev perl nasm
echo $toolname
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxemus
$pwddir/../commonscripts/gitinstaller.sh https://github.com/finalburnneo/FBNeo $toolname
cd $toolname
make sdl2
cd $pwddir
#$pwddir/../commonscripts/createshortcuts.sh $toolname