#/bin/bash
../commonscripts/instalator.sh git
../commonscripts/createshortcuts.sh jslogo
source ../commonscripts/makeopenchangetodir.sh /opt/webapps
../commonscripts/gitinstaller.sh https://github.com/inexorabletash/jslogo