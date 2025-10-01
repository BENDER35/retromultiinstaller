#/bin/bash
pwddir=$(pwd)
utilexe="studio.exe"
source $pwddir/../installers/ldrawpieces_installer.sh
wget -c https://studio.download.bricklink.info/Studio2.0/Archive/2.24.12_1/Studio+2.0.exe -O $utilexe
chmod +x $utilexe
wine ./$utilexe
sudo mv -f $HOME/.local/share/applications/wine/Programs/Studio\ 2.0.desktop /usr/share/applications/studio.desktop
rm -f $utilexe
ln -s /opt/ldraw/tente "$HOME/.wine/drive_c/Program Files/Studio 2.0/ldraw/Custom Parts"
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh studio