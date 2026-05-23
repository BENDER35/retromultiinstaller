#/bin/bash
toolname="obsidian"
pwddir=$(pwd)
version="1.12.7"
if [ `uname -m` == "x86_64" ]; then
    url="https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/Obsidian-${version}.AppImage"
elif [ `uname -m` == "aarch64" ]; then
    url="https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/Obsidian-${version}-arm64.AppImage"
else
    $pwddir/../commonscripts/errorlast.sh "ERROR: Obsidian does NOT support this architecture by the moment."
    exit 1
fi
../commonscripts/appimageinstaller.sh ${toolname} ${url}