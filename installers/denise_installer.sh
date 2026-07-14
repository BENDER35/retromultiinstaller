#!/bin/bash
pwddir=$(pwd)
tool="denise"
project="deniseemu"
version=$(${pwddir}/../commonscripts/sourceforgeversion.sh ${project})
$pwddir/../commonscripts/instalator.sh wget
wget -c https://deac-riga.dl.sourceforge.net/project/deniseemu/v%20${version}/denise_ubuntu2204_v${version}.deb?viasf=1 -O $tool.deb
sudo dpkg -i $tool.deb
sudo apt install -fy
$pwddir/../commonscripts/createshortcuts.sh $tool
rm -f $tool.deb
sudo rm -f /usr/local/share/applications/denise.desktop