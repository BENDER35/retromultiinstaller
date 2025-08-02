#/bin/bash
#VICE Commodore Emulator
pwddir=$(pwd)
version="3.9"
$pwddir/../commonscripts/supertouch.sh vice.log $HOME/.local/state/vice
exit 0
$pwddir/../commonscripts/instalator.sh xa65 p7zip build-essential byacc texi2html flex libreadline-dev libxaw7-dev texinfo libxaw7-dev libgtk2.0-cil-dev libgtkglext1-dev libpulse-dev wget dos2unix libcurl4-gnutls-dev
wget -c https://downloads.sourceforge.net/project/vice-emu/releases/binaries/windows/GTK3VICE-$version-win64.7z
sudo chmod +rx /usr/share/lib/
sudo 7zr x -o/usr/share/lib GTK3VICE-$version-win64.7z GTK3VICE-$version-win64-r37296
sudo mv /usr/share/lib/GTK3VICE-$version-win64-r37296 /usr/share/lib/vice
wget -c https://downloads.sourceforge.net/project/vice-emu/releases/vice-$version.tar.gz
tar -zxvf vice-$version.tar.gz
cd vice-$version
./configure --with-x --without-pulse --with-sdlsound --enable-sdlui2
make
sudo make install
cd ..
$pwddir/../commonscripts/createshortcuts.sh x128
$pwddir/../commonscripts/createshortcuts.sh x64sc
$pwddir/../commonscripts/createshortcuts.sh x64dtv
$pwddir/../commonscripts/createshortcuts.sh xcbm2
$pwddir/../commonscripts/createshortcuts.sh xcbm5x0
$pwddir/../commonscripts/createshortcuts.sh xvic
$pwddir/../commonscripts/createshortcuts.sh xplus4
$pwddir/../commonscripts/createshortcuts.sh xpet
$pwddir/../commonscripts/createshortcuts.sh x128c80