#/bin/bash
#Joyce/Anne: https://malagaoriginal.blogspot.com/2011/04/emulacion-amstrad-pcw-en-gnulinux.html
../commonscripts/instalator.sh build-essential libxml2-dev wget libsdl1.2-dev
joycever="2.5.1"
wget -c http://www.seasip.info/Unix/Joyce/joyce-$joycever.tar.gz
tar zxvf joyce-$joycever.tar.gz 
cd joyce-$joycever/
./configure 
make
sudo make install
cd ..
../commonscripts/createshortcuts.sh xjoyce
../commonscripts/createshortcuts.sh xanne