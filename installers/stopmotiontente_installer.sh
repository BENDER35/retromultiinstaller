#/bin/bash
../commonscripts/instalator.sh wget
../commonscripts/createshortcuts.sh stopmotiontente
source ../commonscripts/makeopenchangetodir.sh /opt/ldraw/webapps/stopmotiontente
wget https://www.dropbox.com/s/7iq2ucjaha622xd/stopmotion.html?dl=1 -O stopmotiontente.html