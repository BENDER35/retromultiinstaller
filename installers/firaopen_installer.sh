#/bin/bash
../commonscripts/createshortcuts.sh pixelpol
sudo apt -y git
git clone https://github.com/bBoxType/FiraSans
sudo cp -rp FiraSans /usr/share/fonts/
sudo fc-cache -f -v