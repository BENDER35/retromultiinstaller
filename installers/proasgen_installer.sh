#/bin/bash
../commonscripts/createshortcuts.sh proasgen
source ../commonscripts/makeopenchangetodir.sh /opt/ldraw/webapps/proasgen
sudo apt -y install wget
wget https://www.dropbox.com/s/rgtxppi4wh6ivcq/proa.html?dl=1 -O proa.html