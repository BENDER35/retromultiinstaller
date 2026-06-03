#/bin/bash
pwddir=$(pwd)
utilname="cadence"
version="1.0"
${pwddir}/../commonscripts/instalator.sh wget
source ../commonscripts/makeopenchangetodir.sh /opt/appimages
wget -c https://github.com/abalore/Cadence-releases/releases/download/v${version}/Cadence-${version}-x86_64.AppImage -O $utilname.AppImage
chmod +x $utilname.AppImage
# $pwddir/../commonscripts/instalator.sh git qt6-base-dev qt6-svg-dev libqt6opengl6-dev libportaudio2 portaudio19-dev build-essential
# source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxemus
# $pwddir/../commonscripts/gitinstaller.sh https://github.com/abalore/Cadence $utilname
# cd $utilname
# qmake6 Cadence.pro
# make -j"$(nproc)"
cd ${pwddir}
${pwddir}/../commonscripts/createshortcuts.sh $utilname
