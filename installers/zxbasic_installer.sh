#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh python3 git
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxemus
$pwddir/../commonscripts/gitinstaller.sh https://github.com/boriel/zxbasic
sudo python3 setup.py install
