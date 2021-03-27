#/bin/bash
sudo apt -y install wget
wget -c https://download.anydesk.com/linux/anydesk_6.0.1-1_amd64.deb
sudo dpkg -i anydesk_6.0.1-1_amd64.deb
sudo apt install -fy
