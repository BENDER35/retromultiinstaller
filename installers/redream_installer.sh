#/bin/bash
pwddir=$(pwd)
toolindex="redream"
#version="1.5.0"
version="1.5.0-1133-g03c2ae9"
toolpath="/opt/linuxemus/redream"
if [ `uname -m` == "x86_64" ]; then
    toolurl="https://redream.io/download/redream.x86_64-linux-v${version}.tar.gz"
elif [[ `uname -m` =~ .*arm.* || `uname -m` == "aarch64" ]]; then
    toolurl="https://redream.io/download/redream.universal-raspberry-linux-v${version}.tar.gz"
else
    $pwddir/../commonscripts/errorlast.sh "ERROR: $0 doesn't support this architecture by the moment."
    exit 1
fi
$pwddir/../commonscripts/instalator.sh wget
source $pwddir/../commonscripts/makeopenchangetodir.sh $toolpath
wget -c $toolurl -O $toolindex.tar.gz
tar -zxvf $toolindex.tar.gz
rm -f $toolindex.tar.gz
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolindex