#/bin/bash
../commonscripts/instalator.sh wget
wget -c https://download.anydesk.com/linux/anydesk_6.3.1-1_amd64.deb
sudo dpkg -i anydesk_6.3.1-1_amd64.deb
sudo apt install -fy