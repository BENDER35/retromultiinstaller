#/bin/bash
../commonscripts/createshortcuts.sh pixelpol
../commonscripts/instalator.sh git
../commonscripts/gitinstaller.sh https://github.com/bBoxType/FiraSans
sudo cp -rp FiraSans /usr/share/fonts/
sudo fc-cache -f -v