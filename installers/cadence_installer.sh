#!/bin/bash
pwddir=$(pwd)
toolname="cadence"
user="abalore"
repo="Cadence-releases"
version=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo})
url="https://github.com/${user}/${repo}/releases/download/v${version}/Cadence-${version}-x86_64.AppImage"
${pwddir}/../commonscripts/appimageinstaller.sh ${toolname} ${url}
# $pwddir/../commonscripts/instalator.sh git qt6-base-dev qt6-svg-dev libqt6opengl6-dev libportaudio2 portaudio19-dev build-essential
# source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxemus
# $pwddir/../commonscripts/gitinstaller.sh https://github.com/abalore/Cadence $utilname
# cd $utilname
# qmake6 Cadence.pro
# make -j"$(nproc)"
#cd ${pwddir}
#${pwddir}/../commonscripts/createshortcuts.sh $utilname
