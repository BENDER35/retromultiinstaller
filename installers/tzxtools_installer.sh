#!/bin/bash
../commonscripts/instalator.sh git python3-png
../commonscripts/gitinstaller.sh https://github.com/shred/tzxtools
cd tzxtools
python3 ./setup.py build
sudo python3 ./setup.py install