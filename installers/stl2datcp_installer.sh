#/bin/bash
sudo apt install -y git build-essential
git clone https://github.com/ondratu/stl2dat-cp
cd stl2dat-cp
make
sudo mv stl2dat /usr/local/bin