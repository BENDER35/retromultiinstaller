#/bin/bash
../commonscripts/instalator.sh git make build-essential
git clone https://github.com/lunderhage/c64tapedecode tap2wav
cd tap2wav
cd src
make
sudo make install