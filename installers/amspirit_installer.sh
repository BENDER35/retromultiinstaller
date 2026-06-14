#/bin/bash
toolname="amspirit"
pwddir=$(pwd)
user="AMSpiriT-Emulator"
repo="amspirit-releases"
version=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo} | sed 's/Lite-//')
arch=`uname -m`
url="https://github.com/${user}/${repo}/releases/download/Lite-${version}/amspirit-lite-qt-${version}-linux-${arch}.AppImage"
#https://github.com/AMSpiriT-Emulator/amspirit-releases/releases/download/Lite-1.10.7/amspirit-lite-qt-1.10.7-linux-aarch64.AppImage
../commonscripts/appimageinstaller.sh ${toolname} ${url}