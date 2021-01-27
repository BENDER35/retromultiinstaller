#/bin/bash
sudo apt -y install git 
sudo apt -y install openjdk-14-jre
../commonscripts/createshortcuts.sh mindustry
source ../commonscripts/makeopenchangetodir.sh /opt/javagames
git clone https://github.com/Anuken/Mindustry mindustry