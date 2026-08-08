#!/bin/bash
../commonscripts/instalator.sh wget 
wget -c http://liveusb.info/multisystem/install-depot-multisystem.sh.tar.bz2
bunzip2 install-depot-multisystem.sh.tar.bz2
tar -xvf install-depot-multisystem.sh.tar
./install-depot-multisystem.sh