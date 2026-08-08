#!/bin/bash
toolname="apotris"
pwddir=$(pwd)
version="4.1.0"
if [ `uname -m` == "x86_64" ]; then
    arch="x64"
elif [ `uname -m` == "aarch64" ]; then
    arch="arm64"
else
    $pwddir/../commonscripts/errorlast.sh "ERROR: Apotris does NOT support this architecture by the moment."
    exit 1
fi
$pwddir/../commonscripts/instalator.sh wget unzip
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxgames/$toolname
wget https://apotrisstorage.blob.core.windows.net/binaries/Apotris-v${version}Linux-${arch}.zip -O $toolname.zip
unzip -xu $toolname.zip
rm -f $toolname.zip
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname
