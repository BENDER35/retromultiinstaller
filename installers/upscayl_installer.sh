#!/bin/bash
toolname="upscayl"
pwddir=$(pwd)
user="upscayl"
repo="upscayl"
version=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo})
url="https://github.com/${user}/${repo}/releases/download/v${version}/upscayl-${version}-linux.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}