#/bin/bash
../commonscripts/instalator.sh git
../commonscripts/createshortcuts.sh eamswordconv
source ../commonscripts/makeopenchangetodir.sh /opt/webapps
../commonscripts/gitinstaller.sh https://gitlab.com/cpcbegin/easiamsword2html eamswordconv