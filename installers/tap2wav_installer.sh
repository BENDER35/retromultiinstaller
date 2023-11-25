#/bin/bash
../commonscripts/instalator.sh git make build-essential
../commonscripts/gitinstaller.sh https://github.com/lunderhage/c64tapedecode tap2wav
cd tap2wav
cd src
make
sudo make install