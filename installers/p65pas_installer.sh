#/bin/bash
../commonscripts/instalator.sh git
../commonscripts/createshortcuts.sh p65pas
source ../commonscripts/makeopenchangetodir.sh /opt/linuxemus
../commonscripts/gitinstaller.sh https://github.com/t-edson/P65Pas p65pas
chmod +x /opt/linuxemus/p65pas/P65Pas-linux