#/bin/bash
../commonscripts/createshortcuts.sh tubogen
source ../commonscripts/makeopenchangetodir.sh /opt/ldraw/webapps
sudo apt -y install wget
wget -rkc http://tente.webcindario.com/tubo.html
mv tente.webcindario.com tubogen