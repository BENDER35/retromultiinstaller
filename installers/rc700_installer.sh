#/bin/bash
toolindex="rc700"
toolpath="/opt/linuxemus/rc700"
toolurl="http://www.jbox.dk/rc702/rc700-src.zip"
../commonscripts/createshortcuts.sh $toolindex
source ../commonscripts/makeopenchangetodir.sh $toolpath
sudo apt -y install wget build-essential
wget -c http://www.jbox.dk/rc702/rc700-src.zip -O $toolindex.zip
unzip -xu $toolindex.zip
make
sudo cp -rp $toolpath/rc-logo.ico /usr/share/pixmaps
#rm $toolindex.zip