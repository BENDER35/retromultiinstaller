#/bin/bash
toolname="amspirit"
pwddir=$(pwd)
version="1.10"
fullversion="1.10.2"
arch=`uname -m`
url="https://github.com/AMSpiriT-Emulator/amspirit-releases/releases/download/Lite-${version}/amspirit-lite-qt-${fullversion}-linux-${arch}.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}