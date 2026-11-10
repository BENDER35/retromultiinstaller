#!/bin/bash
../commonscripts/instalator.sh wget
toolname=tuxape
version="1.1.3"
downloadurl="https://tuxape.amstariga.fr/telechargements/tuxape_${version}_amd64.deb"
wget -c ${downloadurl} -O ${toolname}.deb
sudo dpkg -i ${toolname}.deb
sudo apt install -yf
../commonscripts/createshortcuts.sh ${toolname}