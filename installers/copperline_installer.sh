#!/bin/bash
pwddir=$(pwd)
utilname="copperline"
user="LinuxJedi"
repo="Copperline"
version=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo})
url="https://github.com/${user}/${repo}/releases/download/v${version}/Copperline-${version}-x86_64.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}