#/bin/bash
../commonscripts/createshortcuts.sh retropie
../commonscripts/createshortcuts.sh retropiesetup
source ../commonscripts/makeopenchangetodir.sh /opt/linuxemus
sudo apt -y install git
git clone https://github.com/RetroPie/RetroPie-Setup.git
cd RetroPie-Setup
chmod +x retropie_setup.sh
sudo ./retropie_setup.sh