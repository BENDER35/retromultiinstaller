#/bin/bash
version="119.0.5497.29"
../commonscripts/instalator.sh wget
wget -c https://download5.operacdn.com/pub/opera/desktop/${version}/linux/opera-stable_${version}_amd64.deb -O opera.deb
sudo dpkg -i opera.deb
sudo apt install -fy