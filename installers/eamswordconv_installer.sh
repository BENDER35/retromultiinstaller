#/bin/bash
../commonscripts/instalator.sh git
../commonscripts/createshortcuts.sh eamswordconv
source ../commonscripts/makeopenchangetodir.sh /opt/webapps
git clone https://gitlab.com/cpcbegin/easiamsword2html eamswordconv