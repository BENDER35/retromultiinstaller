#/bin/bash
pwddir=$(pwd)
game="licar"
$pwddir/../commonscripts/instalator.sh git build-essential libsdl2-image-dev libsdl2-mixer-dev git make cmake
$pwddir/../commonscripts/createshortcuts.sh ${game}
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxgames/
$pwddir/../commonscripts/gitinstaller.sh https://git.coom.tech/drummyfish/Licar ${game}
cd ${game}
./make.sh