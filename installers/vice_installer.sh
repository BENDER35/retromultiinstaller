#!/bin/bash
#VICE Commodore Emulator
pwddir=$(pwd)
project="vice-emu"
version=$(${pwddir}/../commonscripts/sourceforgeversion.sh ${project})
versionwin="3.9"
$pwddir/../commonscripts/supertouch.sh vice.log $HOME/.local/state/vice
$pwddir/../commonscripts/instalator.sh xa65 p7zip build-essential byacc texi2html flex libreadline-dev libxaw7-dev texinfo libxaw7-dev libgtk2.0-cil-dev libgtkglext1-dev libpulse-dev wget dos2unix libcurl4-gnutls-dev libsdl2-dev libsdl2-image-dev
wget -c https://downloads.sourceforge.net/project/vice-emu/releases/binaries/windows/GTK3VICE-$versionwin-win64.7z
sudo chmod +rx /usr/share/lib/
sudo 7zr x -o/usr/share/lib GTK3VICE-$version-win64.7z GTK3VICE-$version-win64-r37296
sudo mv /usr/share/lib/GTK3VICE-$version-win64-r37296 /usr/share/lib/vice
wget -c https://downloads.sourceforge.net/project/vice-emu/releases/vice-$version.tar.gz
tar -zxvf vice-$version.tar.gz
cd vice-$version
./configure --with-x --without-pulse --with-sdlsound --enable-sdlui2
make
sudo make install
cd $pwddir
emulators=(x64sc x64dtv xcbm2 xcbm5x0 xvic xplus4 xpet x128 x128c80)
for i in "${emulators[@]}"
do
    $pwddir/../commonscripts/createshortcuts.sh $i
done