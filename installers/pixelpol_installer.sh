#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget unrar default-jre
wget -c https://csdb.dk/getinternalfile.php/206465/ppolizei.zip
unzip -ux ppolizei.zip
mkdir -p /opt/javaemus
if [ `uname -m` == "x86_64" ]; then
    cp -rp ppolizei_release/linux64 /opt/javaemus/pixelpol
elif [ `uname -m` == "i686" ]; then
    cp -rp ppolizei_release/linux32 /opt/javaemus/pixelpol
else
    cp -rp ppolizei_release/linux32 /opt/javaemus/pixelpol
fi
cd $pwddir/
$pwddir/../commonscripts/createshortcuts.sh pixelpol