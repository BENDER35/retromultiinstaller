#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/ldraw/webapps/stopmotiontente
wget https://www.dropbox.com/s/7iq2ucjaha622xd/stopmotion.html?dl=1 -O stopmotiontente.html
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh stopmotiontente