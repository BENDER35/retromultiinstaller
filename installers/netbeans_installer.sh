#!/bin/bash
pwddir=$(pwd)
toolname="netbeans"
$pwddir/../commonscripts/instalator.sh wget default-jre curl gawk
version=$(curl -s "https://api.github.com/repos/apache/netbeans/releases/latest" | grep -o '"tag_name": "[^"]*' | cut -d'"' -f4 | sed 's/RELEASE-//')
toolurl="https://archive.apache.org/dist/netbeans/netbeans-installers/${version}/Apache-NetBeans-$version-bin-linux-x64.sh"
toolurl="https://archive.apache.org/dist/netbeans/netbeans/${version}/netbeans-${version}-bin.zip"
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxutils/
wget $toolurl -O $toolname.zip
unzip -xu $toolname.zip
rm -f $toolname.zip
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname