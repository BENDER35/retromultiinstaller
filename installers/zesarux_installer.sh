#/bin/bash
../commonscripts/instalator.sh git build-essential libsdl1.2-dev libncurses5-dev libaal-dev libcaca-dev
../commonscripts/gitinstaller.sh https://github.com/chernandezba/zesarux
cd zesarux
git pull
cd src
./configure
make
sudo make install
cd ../..
../commonscripts/createshortcuts.sh zesarux