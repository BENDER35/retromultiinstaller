#/bin/bash
toolindex="redream"
#version="1.5.0"
version="1.5.0-1133-g03c2ae9"
toolpath="/opt/linuxemus/redream"
if [ `uname -m` == "x86_64" ]; then
    toolurl="https://redream.io/download/redream.x86_64-linux-v${version}.tar.gz"
elif [[ `uname -m` =~ .*arm.* ]]; then
    toolurl="https://redream.io/download/redream.aarch32-raspberry-linux-v${version}.tar.gz"
else
    end
fi
../commonscripts/instalator.sh wget
../commonscripts/createshortcuts.sh $toolindex
source ../commonscripts/makeopenchangetodir.sh $toolpath
wget -c $toolurl -O $toolindex.tar.gz
tar -zxvf $toolindex.tar.gz
rm -f $toolindex.tar.gz
