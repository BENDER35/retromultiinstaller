#/bin/bash
../commonscripts/instalator.sh wget
../commonscripts/createshortcuts.sh tubogen
source ../commonscripts/makeopenchangetodir.sh /opt/ldraw/webapps
wget -rkc http://tente.webcindario.com/tubo.html
mv tente.webcindario.com tubogen