#!/bin/bash
toolname="amspirit"
pwddir=$(pwd)
user="AMSpiriT-Emulator"
repo="amspirit-releases"
version=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo} | sed 's/Lite-//')
arch=`uname -m`
#url="https://github.com/${user}/${repo}/releases/download/Lite-${version}/Amspirit-Lite-Qt-${version}-${arch}.AppImage"
url="https://github.com/AMSpiriT-Emulator/amspirit-releases/releases/download/Lite-1.13/Amspirit-Lite-Qt-1.13.4-x86_64.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}