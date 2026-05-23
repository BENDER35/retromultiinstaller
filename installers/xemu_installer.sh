#/bin/bash
toolname="xemu"
version="0.8.135"
arch=`uname -m`
url="https://github.com/xemu-project/xemu/releases/download/v${version}/xemu-${version}-${arch}.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}
