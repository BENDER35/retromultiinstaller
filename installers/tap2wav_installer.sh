#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh git make build-essential
$pwddir/../commonscripts/gitinstaller.sh https://github.com/lunderhage/c64tapedecode tap2wav
cd tap2wav
cd src
make
sudo make install