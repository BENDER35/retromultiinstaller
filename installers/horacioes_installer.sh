#/bin/bash
../commonscripts/createshortcuts.sh horacioes
source ../commonscripts/makeopenchangetodir.sh /opt/linuxgames
sudo apt -y wget
wget -c t https://computeremuzone.com/pc/horacio_linux.tar.gz
tar zxvf horacio_linux.tar.gz
mv -f horacio-2.0 horacioes
rm -f horacio_linux.tar.gz