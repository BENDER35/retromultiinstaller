#/bin/bash
toolname="ppsspp"
pwddir=$(pwd)
version="1.20.4"
arch=`uname -m`
url="https://github.com/hrydgard/ppsspp/releases/download/v${version}/PPSSPP-v${version}-anylinux-x86_64.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}