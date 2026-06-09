#/bin/bash
toolname="freetube"
version="0.24.1"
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
