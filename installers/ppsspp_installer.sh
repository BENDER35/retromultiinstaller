#!/bin/bash
pwddir=$(pwd)
toolname="ppsspp"
user="hrydgard"
repo="ppsspp"
version=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo})
arch=`uname -m`
url="https://github.com/${user}/${repo}/releases/download/v${version}/PPSSPP-v${version}-anylinux-x86_64.AppImage"
${pwddir}/../commonscripts/appimageinstaller.sh ${toolname} ${url}