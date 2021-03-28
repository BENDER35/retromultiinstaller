#/bin/bash
../commonscripts/createshortcuts.sh stopmotiontente
source ../commonscripts/makeopenchangetodir.sh /opt/ldraw/webapps/stopmotiontente
sudo apt -y install wget
wget https://www.dropbox.com/s/7iq2ucjaha622xd/stopmotion.html?dl=1 -O stopmotiontente.html