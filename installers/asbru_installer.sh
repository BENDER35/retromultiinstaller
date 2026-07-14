#!/bin/bash
../commonscripts/instalator.sh curl 
curl -1sLf 'https://dl.cloudsmith.io/public/asbru-cm/release/cfg/setup/bash.deb.sh' | sudo -E bash
sudo apt -y install asbru-cm