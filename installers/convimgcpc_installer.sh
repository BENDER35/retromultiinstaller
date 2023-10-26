#/bin/bash
../commonscripts/instalator.sh wget wine winetricks
../commonscripts/createshortcuts.sh convimgcpc
source ../commonscripts/makeopenchangetodir.sh /opt/winemus/convimgcpc
winetricks mfc42
wget -c https://www.amstrad.es/v5.4/downloads/convimgcpc.zip -O convimgcpc.zip
unzip -xu convimgcpc.zip
rm -f convimgcpc.zip