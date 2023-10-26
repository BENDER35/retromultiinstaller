#/bin/bash
../commonscripts/instalator.sh git
git clone https://gitlab.com/cpcbegin/splitpather
sudo cp splitpather/splitpather /usr/local/bin
sudo chmod +x /usr/local/bin/splitpather