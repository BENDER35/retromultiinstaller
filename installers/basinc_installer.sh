#/bin/bash
toolname="basinc"
../installers/wine_installer.sh
../commonscripts/createshortcuts.sh $toolname
../commonscripts/instalator.sh wget
source ../commonscripts/makeopenchangetodir.sh /opt/winemus/$toolname
wget -c https://arda.kisafilm.org/fish/BasinC180Portable.zip -O $toolname.zip
unzip -xu $toolname.zip
rm -f $toolname.zip