#!/bin/bash
pwddir=$(pwd)
utilexe="studio.exe"
version="2.25.11_3"
source $pwddir/../installers/ldrawpieces_installer.sh
wget -c https://studio.download.bricklink.info/Studio2.0/Archive/$version/Studio+2.0.exe -O $utilexe
chmod +x $utilexe
wine ./$utilexe
sudo mv -f $HOME/.local/share/applications/wine/Programs/Studio\ 2.0.desktop $pwddir/../shotcuts/usr/share/applications/studio.desktop
rm -f $utilexe
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh studio
ln -s /opt/ldraw/tente "$HOME/.wine/drive_c/Program Files/Studio 2.0/ldraw/Custom Parts"
rm -f $pwddir/../shotcuts/usr/share/applications/studio.desktop