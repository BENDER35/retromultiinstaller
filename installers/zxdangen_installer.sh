#/bin/bash
sudo apt -y install wget openjdk-8-jre
lang=$(locale | grep LANGUAGE | cut -d= -f2 | cut -d_ -f1)
toolindex="zxdangen"
toolurl="http://www.dandare.es/Descargas/dandanator-mini-10.2.jar"
toolpath="/opt/javaemus"
../commonscripts/createshortcuts.sh $toolindex
source ../commonscripts/makeopenchangetodir.sh $toolpath/$toolindex
wget -c $toolurl -O $toolindex.jar
