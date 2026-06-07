#/bin/bash
toolname="shotcut"
version="26.4.30"
arch=`uname -m`
url="https://sourceforge.net/projects/shotcut/files/v${version}/shotcut-linux-x86_64-${version}.AppImage/download"
../commonscripts/appimageinstaller.sh ${toolname} ${url}