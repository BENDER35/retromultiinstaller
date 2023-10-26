#/bin/bash
../commonscripts/instalator.sh python3 git make build-essential
../commonscripts/createshortcuts.sh basiliskii
git clone https://github.com/cebix/macemu
cd macemu/BasiliskII/src/Unix
./autogen.sh
make
sudo make install
