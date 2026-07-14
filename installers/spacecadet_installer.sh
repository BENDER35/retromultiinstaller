#!/bin/bash
pwddir=$(pwd)
tool="spacecadet"
$pwddir/../commonscripts/instalator.sh build-essential libsdl2-dev libsdl2-image-dev libsdl2-mixer-dev
#source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxgames
$pwddir/../commonscripts/gitinstaller.sh https://github.com/k4zmu2a/SpaceCadetPinball $tool
cd $tool
mkdir build
cd build
cmake ..
make
cd ../bin
wget https://56k.es/downloads/Pinball.tar.gz
tar xfvz Pinball.tar.gz
sudo mkdir -p /usr/local/share/SpaceCadetPinball
sudo cp -pRv Pinball/* /usr/local/share/SpaceCadetPinball/
sudo cp -pRv SpaceCadetPinball /usr/local/bin/
sudo chmod +x /usr/local/bin/SpaceCadetPinball
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $tool