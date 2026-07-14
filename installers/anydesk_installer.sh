#!/bin/bash
../commonscripts/instalator.sh wget gawk
version=$(curl -s "http://deb.anydesk.com/dists/all/main/binary-amd64/Packages" | awk '/^[Vv]ersion:/ {print $2; exit}')
wget -c https://download.anydesk.com/linux/anydesk_${version}_amd64.deb
sudo dpkg -i anydesk_${version}_amd64.deb
sudo apt install -fy