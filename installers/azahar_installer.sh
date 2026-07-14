#!/bin/bash
pwddir=$(pwd)
utilname="azahar"
user="azahar-emu"
repo="azahar"
version=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo})
url="https://github.com/${user}/${repo}/releases/download/${version}/azahar.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}