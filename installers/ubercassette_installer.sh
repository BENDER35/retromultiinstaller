#!/bin/bash
../commonscripts/instalator.sh build-essential libc6-dev git
../commonscripts/gitinstaller.sh https://github.com/DusteDdk/ubercassette
cd ubercassette
cd src
make
sudo chmod +x ubercassette
sudo cp ubercassette /usr/local/bin