#!/bin/bash
#https://github.com/angryip/ipscan/
../commonscripts/instalator.sh wget default-jre
pwddir=$(pwd)
user="angryip"
repo="ipscan"
version=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo})
toolname=ipscan
arch=`uname -m`
if [ $arch == "x86_64" ]; then
    hardware="amd64"
elif [ $arch == "aarch64" ]; then
    hardware="all"
elif [ $arch == "armv7l" ]; then
    hardware="all"
else
    ../commonscripts/errorlast.sh "ERROR: 'angryipscanner' does NOT support this architecture by the moment."
    exit
fi
downloadurl="https://github.com/${user}/${repo}/releases/download/${version}/ipscan_${version}_${hardware}.deb"
wget -c ${downloadurl} -O ${toolname}.deb
sudo dpkg -i ${toolname}.deb
sudo apt install -fy
