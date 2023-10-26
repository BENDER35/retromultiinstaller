#/bin/bash
../commonscripts/instalator.sh wget
wget -c https://download5.operacdn.com/pub/opera/desktop/98.0.4759.15/linux/opera-stable_98.0.4759.15_amd64.deb -O opera.deb
sudo dpkg -i opera.deb
sudo apt install -fy
