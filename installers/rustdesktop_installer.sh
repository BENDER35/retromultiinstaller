#!/bin/bash
pwddir=$(pwd)
user="rustdesk"
repo="rustdesk"
version=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo})
toolindex="rustdesk"
toolversion=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo})
downloadurl="https://github.com/${user}/${repo}/releases/download"
toolpath="/opt/linuxemus/$toolindex"
if [ `uname -m` == "x86_64" ]; then
    toolurl="$downloadurl/$toolversion/$toolindex-$toolversion.deb"
elif [[ `uname -m` =~ .*arm.* ]]; then
    toolurl="$downloadurl/$toolversion/$toolindex-$toolversion-raspberry-armhf.deb"
else
    end
fi
$pwddir/../commonscripts/instalator.sh wget
source ../commonscripts/makeopenchangetodir.sh $toolpath
wget -c $toolurl -O $toolindex.deb
sudo dpkg -i $toolindex.deb
sudo apt install -yf
rm -f $toolindex.deb
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolindex