#/bin/bash
../commonscripts/instalator.sh git
../commonscripts/createshortcuts.sh retropie
../commonscripts/createshortcuts.sh retropiesetup
source ../commonscripts/makeopenchangetodir.sh /opt/linuxemus
git clone https://github.com/RetroPie/RetroPie-Setup.git
cd RetroPie-Setup
chmod +x retropie_setup.sh
sudo ./retropie_setup.sh