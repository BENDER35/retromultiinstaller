#/bin/bash
pwddir=$(pwd)
toolname="netbeans"
version="25"
toolurl="https://archive.apache.org/dist/netbeans/netbeans-installers/${version}/Apache-NetBeans-$version-bin-linux-x64.sh"
toolurl="https://archive.apache.org/dist/netbeans/netbeans/${version}/netbeans-${version}-bin.zip"
$pwddir/../commonscripts/instalator.sh wget default-jre
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxutils/
wget $toolurl -O $toolname.zip
unzip -xu $toolname.zip
rm -f $toolname.zip
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname