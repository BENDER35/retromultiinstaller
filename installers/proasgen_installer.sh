#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/ldraw/webapps/proasgen
wget https://www.dropbox.com/s/rgtxppi4wh6ivcq/proa.html?dl=1 -O proa.html
cd $pwddir/
$pwddir/../commonscripts/createshortcuts.sh proasgen