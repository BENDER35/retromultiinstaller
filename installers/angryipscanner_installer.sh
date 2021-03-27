#/bin/bash
#https://github.com/angryip/ipscan/
sudo apt -y install wget
wget -c https://github.com/angryip/ipscan/releases/download/3.7.3/ipscan_3.7.3_amd64.deb
sudo dpkg -i ipscan_3.7.3_amd64.deb
sudo apt install -fy