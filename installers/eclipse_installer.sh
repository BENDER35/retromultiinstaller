#!/bin/bash
pwddir=$(pwd)
toolname="eclipse"
if [ `uname -m` == "x86_64" ]; then
    toolurl="https://ftp.acc.umu.se/mirror/eclipse.org/oomph/epp/2025-09/M1/eclipse-inst-jre-linux64.tar.gz"
elif [ `uname -m` == "aarch64" ]; then
    toolurl="https://ftp.acc.umu.se/mirror/eclipse.org/oomph/epp/2025-09/M1/eclipse-inst-jre-linux-aarch64.tar.gz"
else
    $pwddir/../commonscripts/errorlast.sh "ERROR: Eclipse doen't support this architecture by the moment."
    exit
fi
$pwddir/../commonscripts/instalator.sh wget default-jre
wget $toolurl -O $toolname.tar.gz
tar -zxvf $toolname.tar.gz
cd eclipse-installer
./eclipse-inst
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname