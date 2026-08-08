#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/ldraw/webapps
wget -rkc http://tente.webcindario.com/tubo.html
mv tente.webcindario.com tubogen
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh tubogen