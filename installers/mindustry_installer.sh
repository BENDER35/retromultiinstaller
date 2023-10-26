#/bin/bash
../commonscripts/instalator.sh git openjdk-14-jre
../commonscripts/createshortcuts.sh mindustry
source ../commonscripts/makeopenchangetodir.sh /opt/javagames
git clone https://github.com/Anuken/Mindustry mindustry