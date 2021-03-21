#/bin/bash
../commonscripts/createshortcuts.sh jslogo
source ../commonscripts/makeopenchangetodir.sh /opt/webapps
sudo apt -y install git
git clone https://github.com/inexorabletash/jslogo