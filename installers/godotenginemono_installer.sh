#!/bin/bash
toolnameshot="godotengine"
toolname="godotenginemono"
pwddir=$(pwd)
user="godotengine"
repo="godot-builds"
version=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo})
if [ `uname -m` == "x86_64" ]; then
    arch="x86_64"
elif [ `uname -m` == "i686" ]; then
    arch="x86_32"
elif [ `uname -m` == "aarch64" ]; then
    arch="arm64"
elif [ `uname -m` == "armv7l" ]; then
    arch="arm32"
else
    $pwddir/../commonscripts/errorlast.sh "ERROR: Godot Engine Mono does NOT support this architecture by the moment."
    exit 1
fi
$pwddir/../commonscripts/instalator.sh wget unzip
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxutils/$toolname
wget -c https://github.com/${user}/${repo}/releases/download/${version}/Godot_v${version}_mono_linux.${arch}.zip -O $toolnameshort.zip
unzip -xu $toolname.zip
mv Godot* $toolname
chmod +x $toolname
rm -f $toolname.zip
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname