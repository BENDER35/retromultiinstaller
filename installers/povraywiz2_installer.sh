#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/ldraw/webapps/povraywiz2
wget https://www.dropbox.com/s/bffd8t1mcwxosqu/pov.html?dl=1 -O pov.html
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh povraywiz2
