#!/bin/bash
pwddir=$(pwd)
toolname="xemu"
user="xemu-project"
repo="xemu"
version=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo})
arch=`uname -m`
url="https://github.com/${user}/${repo}/releases/download/v${version}/xemu-${version}-${arch}.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}
