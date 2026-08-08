#!/bin/bash
../commonscripts/instalator.sh wget
utilindex="eggs"
#https://sourceforge.net/projects/penguins-eggs/files/Packages/debs/penguins-eggs_25.7.14-1_amd64.deb/download
if [ `uname -m` == "x86_64" ]; then
    utilurl="https://sourceforge.net/projects/penguins-eggs/files/Packages/debs/penguins-eggs_25.7.14-1_amd64.deb"
elif [ `uname -m` == "x86" ]; then
    utilurl="https://sourceforge.net/projects/penguins-eggs/files/Packages/debs/old/penguins-eggs_10.1.1-18_i386.deb"
elif [ `uname -m` == "aarch64" ]; then
    utilurl="https://sourceforge.net/projects/penguins-eggs/files/Packages/debs/old/penguins-eggs_10.1.1-18_arm64.deb"
else
    ../commonscripts/errorlast.sh "ERROR: Eggs doen't support this architecture by the moment."
    exit
fi
wget -c $utilurl -O $utilindex.deb
sudo dpkg -i $utilindex.deb
sudo apt install -f
sudo eggs dad -d
sudo eggs calamares --install