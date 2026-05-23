#/bin/bash
toolname="edconv"
version="1.4.3"
if [ `uname -m` == "x86_64" ]; then
    arch="x86_64"
elif [ `uname -m` == "aarch64" ]; then
    arch="arm64"
else
    ../commonscripts/errorlast.sh "ERROR: Edconv does NOT support this architecture by the moment."
    exit 1
fi
$url="https://github.com/edneyosf/Edconv/releases/download/${version}/Edconv-${version}-${arch}.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}