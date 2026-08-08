#!/bin/bash
pwddir=$(pwd)
toolname="losslesscut"
user="mifi"
repo="lossless-cut"
version=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo})
url="https://github.com/${user}/${repo}/releases/download/v${version}/LosslessCut-linux-x86_64.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}