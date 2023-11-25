#/bin/bash
../commonscripts/instalator.sh git openjdk-14-jre
../commonscripts/createshortcuts.sh mindustry
source ../commonscripts/makeopenchangetodir.sh /opt/javagames
../commonscripts/gitinstaller.sh https://github.com/Anuken/Mindustry mindustry