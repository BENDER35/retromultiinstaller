#/bin/bash
toolname="friction"
version="0.9.6.1"
if [ `uname -m` == "x86_64" ]; then
    arch="x86_64"
else
    ../commonscripts/errorlast.sh "ERROR: Friction graphics does NOT support this architecture by the moment."
    exit 1
fi
url="https://github.com/friction2d/friction/releases/download/v${version}/Friction-${version}-${arch}.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}