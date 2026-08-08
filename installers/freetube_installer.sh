#!/bin/bash
toolname="freetube"
version=$(curl -sL https://freetubeapp.io/#download | grep -oE 'v[0-9]+\.[0-9]+\.[0-9]+' | head -n 1 | tr -cd '0-9.')
echo $version
if [ `uname -m` == "x86_64" ]; then
    arch="amd64"
elif [ `uname -m` == "aarch64" ]; then
    arch="arm64"
elif [ `uname -m` == "armv7l" ]; then
    arch="armv7l"
else
    ../commonscripts/errorlast.sh "ERROR: Freetube does NOT support this architecture by the moment."
    exit 1
fi
url="https://github.com/FreeTubeApp/FreeTube/releases/download/v${version}-beta/freetube-${version}-beta-${arch}.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}
