#/bin/bash
../commonscripts/instalator.sh git libqt4-dev zlib1g-dev build-essential
../commonscripts/createshortcuts.sh leocadtente
../commonscripts/createshortcuts.sh leocadlego
../commonscripts/createshortcuts.sh leocadexincastillos
source ../commonscripts/tenteinit.sh
../commonscripts/gitinstaller.sh https://github.com/leozide/leocad/
cd leocad
qmake leocad.pro
make
sudo make install
