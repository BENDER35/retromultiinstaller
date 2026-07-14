#!/bin/bash
pwddir=$(pwd)
toolname="ddosutils"
toolurl="https://github.com/pulkomandy/ddosutils"
$pwddir/../commonscripts/instalator.sh git build-essential libsdl2-dev libsdl2-ttf-dev libsdl2-image-dev
$pwddir/../commonscripts/gitinstaller.sh $toolurl $toolname
cd $toolname
make -f makefile.gcc
sudo cp *.exe /usr/local/bin