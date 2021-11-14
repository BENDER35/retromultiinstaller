#/bin/bash
../commonscripts/createshortcuts.sh cpcec-gtk
sudo apt -y install wget
wget -c https://gitlab.com/norecess464/cpcec-gtk/-/raw/master/cpcec-gtk.deb
sudo dpkg -i cpcec-gtk.deb
sudo apt install -yf