#/bin/bash
#https://github.com/angryip/ipscan/
../commonscripts/instalator.sh wget
wget -c https://github.com/angryip/ipscan/releases/download/3.9.1/ipscan_3.9.1_amd64.deb -O ipscan.deb
sudo dpkg -i ipscan.deb
sudo apt install -fy
