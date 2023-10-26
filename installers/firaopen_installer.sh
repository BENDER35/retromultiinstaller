#/bin/bash
../commonscripts/createshortcuts.sh pixelpol
../commonscripts/instalator.sh git
git clone https://github.com/bBoxType/FiraSans
sudo cp -rp FiraSans /usr/share/fonts/
sudo fc-cache -f -v