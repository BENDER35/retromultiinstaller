#/bin/bash
../commonscripts/instalator.sh git
../commonscripts/createshortcuts.sh jslogo
source ../commonscripts/makeopenchangetodir.sh /opt/webapps
git clone https://github.com/inexorabletash/jslogo