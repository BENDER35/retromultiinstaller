#/bin/bash
version="7.0.0-1"
../commonscripts/instalator.sh wget
wget -c https://download.anydesk.com/linux/anydesk_${version}_amd64.deb
sudo dpkg -i anydesk_${version}_amd64.deb
sudo apt install -fy