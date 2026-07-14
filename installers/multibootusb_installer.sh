#!/bin/bash
toolname="multibootusb"
toolurl="https://github.com/mbusb/multibootusb"
#../commonscripts/createshortcuts.sh $toolname
../commonscripts/instalator.sh git libxcb-randr0-dev libxcb-xtest0-dev libxcb-xinerama0-dev libxcb-shape0-dev libxcb-xkb-dev python3-distutils
../commonscripts/gitinstaller.sh $toolurl $toolname
cd $toolname
chmod +x ./install.py
sudo ./install.py
