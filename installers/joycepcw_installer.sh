#!/bin/bash
#Joyce/Anne: https://malagaoriginal.blogspot.com/2011/04/emulacion-amstrad-pcw-en-gnulinux.html
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh build-essential libxml2-dev wget libsdl1.2-dev
joycever="2.5.4"
wget -c http://www.seasip.info/Unix/Joyce/joyce-$joycever.tar.gz
tar zxvf joyce-$joycever.tar.gz 
cd joyce-$joycever/
./configure 
make
sudo make install
mkdir -p $HOME/wsurface/Boot
touch $HOME/wsurface/Boot/joycebt.xml
touch $HOME/wsurface/joycehw.xml
touch $HOME/wsurface/Boot/annehw.xml
touch $HOME/wsurface/annehw.xml
ln -s $HOME/wsurface $HOME/Joyce
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh xjoyce
$pwddir/../commonscripts/createshortcuts.sh xanne
