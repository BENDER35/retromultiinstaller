#/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/createshortcuts.sh digger
$pwddir/../commonscripts/instalator.sh build-essential libsdl2-image-dev libsdl2-mixer-dev
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxgames
git clone https://github.com/sobomax/digger
cd digger
make