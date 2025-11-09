#/bin/bash
toolname="obsidian"
pwddir=$(pwd)
version="1.9.14"
if [ `uname -m` == "x86_64" ]; then
    url="https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/Obsidian-${version}.AppImage"
elif [ `uname -m` == "aarch64" ]; then
    url="https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/Obsidian-${version}-arm64.AppImage"
else
    $pwddir/../commonscripts/errorlast.sh "ERROR: Obsidian does NOT support this architecture by the moment."
    exit 1
fi
$pwddir/../commonscripts/instalator.sh wget unzip
source ../commonscripts/makeopenchangetodir.sh /opt/appimages
wget ${url} -O $toolname.AppImage
chmod +x $toolname.AppImage
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname