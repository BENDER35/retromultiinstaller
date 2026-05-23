#/bin/bash
toolname="xeniaedge"
pwddir=$(pwd)
version="882cd7e"
arch=`uname -m`
$pwddir/../commonscripts/instalator.sh wget unzip
source ../commonscripts/makeopenchangetodir.sh /opt/appimages
wget https://github.com/has207/xenia-edge/releases/download/${version}/xenia_edge_linux.AppImage -O $toolname.AppImage
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname
