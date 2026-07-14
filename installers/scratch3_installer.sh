#!/bin/bash
../commonscripts/instalator.sh wget
wget -c https://github.com/redshaderobotics/scratch3.0-linux/releases/download/3.3.0/scratch-desktop_3.3.0_amd64.deb -O scratch3.deb
sudo dpkg -i scratch3.deb
sudo apt install -fy