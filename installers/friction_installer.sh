#!/bin/bash
toolname="friction"
pwddir=$(pwd)
user="friction2d"
repo="friction"
version=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo})
if [ `uname -m` == "x86_64" ]; then
    arch="x86_64"
else
    ../commonscripts/errorlast.sh "ERROR: Friction graphics does NOT support this architecture by the moment."
    exit 1
fi
url="https://github.com/${user}/${repo}/releases/download/v${version}/Friction-${version}-${arch}.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}