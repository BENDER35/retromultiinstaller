#/bin/bash
../commonscripts/createshortcuts.sh eamswordconv
source ../commonscripts/makeopenchangetodir.sh /opt/webapps
sudo apt -y install git
git clone https://gitlab.com/cpcbegin/easiamsword2html eamswordconv