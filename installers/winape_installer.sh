#/bin/bash
../installers/wine_installer.sh
../installers/mscorefonts_installer.sh
../commonscripts/createshortcuts.sh winape
../commonscripts/instalator.sh wget
source ../commonscripts/makeopenchangetodir.sh /opt/winemus/winape
wget -c http://www.winape.net/download/WinAPE20B2.zip -O winape.zip
unzip -xu winape.zip
rm -f winape.zip