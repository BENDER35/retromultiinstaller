#!/bin/bash
pwddir=$(pwd)
toolname="ventoy"
user="ventoy"
repo="Ventoy"
toolversion=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo})
toolurl="https://github.com/${user}/${repo}/releases/download/v$toolversion/ventoy-$toolversion-linux.tar.gz"
$pwddir/../commonscripts/instalator.sh wget
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxutils
wget $toolurl -O $toolname.tar.gz
tar -zxvf $toolname.tar.gz
mv $toolname-$toolversion $toolname
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname
