#!/bin/bash
toolname="amspirit"
pwddir=$(pwd)
user="AMSpiriT-Emulator"
repo="amspirit-releases"
version=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo} | sed 's/Lite-//')
arch=`uname -m`
url="https://github.com/${user}/${repo}/releases/download/Lite-${version}/Amspirit-Lite-Qt-${version}-${arch}.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}