#/bin/bash
toolname="flycast"
pwddir=$(pwd)
version="2.6"
arch=`uname -m`
url="https://github.com/flyinghead/flycast/releases/download/v${version}/flycast-x86_64.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}