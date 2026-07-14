#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh python3 git make build-essential
$pwddir/../commonscripts/gitinstaller.sh https://github.com/cebix/macemu
cd macemu/BasiliskII/src/Unix
./autogen.sh
make
sudo make install
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh basiliskii
