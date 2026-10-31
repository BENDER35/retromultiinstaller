#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget
wget -c https://www.norecess464.com/assets/downloads/cpcec-gtk.deb
sudo dpkg -i cpcec-gtk.deb
sudo apt install -yf
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh cpcec-gtk