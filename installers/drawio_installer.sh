#!/bin/bash
#https://github.com/angryip/ipscan/
../commonscripts/instalator.sh wget
wget -c https://github.com/jgraph/drawio-desktop/releases/download/v13.9.9/draw.io-amd64-13.9.9.deb
sudo dpkg -i draw.io-amd64-13.9.9.deb
sudo apt install -fy