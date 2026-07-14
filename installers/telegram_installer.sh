#!/bin/bash
pwddir=$(pwd)
toolname="telegram"
toolurl="https://telegram.org/dl/desktop/linux"
pathdest="/opt/linuxutils"
$pwddir/../commonscripts/instalator.sh wget xz-utils
source $pwddir/../commonscripts/makeopenchangetodir.sh $pathdest
wget $toolurl -O $toolname.tar.xz
tar -xf $toolname.tar.xz
chmod +x Telegram/Telegram
rm -f $toolname.tar.xz
rm -f $HOME/.local/share/applications/org.telegram.desktop.*.desktop
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname