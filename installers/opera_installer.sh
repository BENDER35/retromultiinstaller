#!/bin/bash
../commonscripts/instalator.sh wget gawk
version=$(curl -s "https://deb.opera.com/opera-stable/dists/stable/non-free/binary-amd64/Packages" | awk '/^Version:/ {print $2; exit}')
wget -c https://download5.operacdn.com/pub/opera/desktop/${version}/linux/opera-stable_${version}_amd64.deb -O opera.deb
sudo dpkg -i opera.deb
sudo apt install -fy