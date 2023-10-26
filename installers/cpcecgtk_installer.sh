#/bin/bash
../commonscripts/createshortcuts.sh cpcec-gtk
../commonscripts/instalator.sh wget
wget -c https://bitbucket.org/norecess464/cpcec-gtk/src/master/cpcec-gtk.deb
sudo dpkg -i cpcec-gtk.deb
sudo apt install -yf