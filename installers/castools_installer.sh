#/bin/bash
../commonscripts/instalator.sh git make build-essential
git clone https://github.com/joyrex2001/castools
cd castools
make
sudo make install