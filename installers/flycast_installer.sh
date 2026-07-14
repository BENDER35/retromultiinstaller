#!/bin/bash
toolname="flycast"
pwddir=$(pwd)
user="flyinghead"
repo="flycast"
version=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo})
arch=`uname -m`
url="https://github.com/${user}/${repo}/releases/download/v${version}/flycast-x86_64.AppImage"
${pwddir}/../commonscripts/appimageinstaller.sh ${toolname} ${url}