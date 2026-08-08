#!/bin/bash
pwddir=$(pwd)
toolname="obsidian"
user="obsidianmd"
repo="obsidian-releases"
version=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo})
if [ `uname -m` == "x86_64" ]; then
    url="https://github.com/${user}/${repo}/releases/download/v${version}/Obsidian-${version}.AppImage"
elif [ `uname -m` == "aarch64" ]; then
    url="https://github.com/${user}/${repo}/releases/download/v${version}/Obsidian-${version}-arm64.AppImage"
else
    $pwddir/../commonscripts/errorlast.sh "ERROR: Obsidian does NOT support this architecture by the moment."
    exit 1
fi
../commonscripts/appimageinstaller.sh ${toolname} ${url}