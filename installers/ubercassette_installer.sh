#/bin/bash
../commonscripts/instalator.sh build-essential libc6-dev git
git clone https://github.com/DusteDdk/ubercassette
cd ubercassette
cd src
make
sudo chmod +x ubercassette
sudo cp ubercassette /usr/local/bin