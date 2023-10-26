#/bin/bash
../commonscripts/instalator.sh wget
../commonscripts/createshortcuts.sh povraywiz2
source ../commonscripts/makeopenchangetodir.sh /opt/ldraw/webapps/povraywiz2
wget https://www.dropbox.com/s/bffd8t1mcwxosqu/pov.html?dl=1 -O pov.html