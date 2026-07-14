#!/bin/bash
../commonscripts/instalator.sh build-essential make git
../commonscripts/gitinstaller.sh https://github.com/mtfuji/tap2wav tapx1g2wav
cd tapx1g2wav
make
sudo chmod +x tap2wav
sudo cp tap2wav /usr/local/bin/tapx1g2wav