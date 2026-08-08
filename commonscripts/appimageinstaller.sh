#!/bin/bash
# $1: toolname
# $2: url
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget unzip fuse libfuse2t64
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/appimages
wget -N ${2} -O ${1}.AppImage
chmod +x ${1}.AppImage
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/appimages/${1}.AppImage.home
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh ${1}
