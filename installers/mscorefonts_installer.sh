#!/bin/bash
../commonscripts/instalator.sh wget
wget http://ftp.de.debian.org/debian/pool/contrib/m/msttcorefonts/ttf-mscorefonts-installer_3.8_all.deb -P ~/
sudo dpkg -i ~/ttf-mscorefonts-installer_3.8_all.deb
rm ~/ttf-mscorefonts-installer_3.8_all.deb