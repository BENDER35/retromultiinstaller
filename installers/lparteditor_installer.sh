#/bin/bash
toolname="ldparteditor"
../commonscripts/createshortcuts.sh $toolname
source ../commonscripts/makeopenchangetodir.sh /opt/ldraw/software
sudo apt install -y git build-essential ant
sudo apt install -y openjdk-17-jre
git clone https://github.com/nilsschmidt1337/ldparteditor $toolname
cd $toolname
ant -noinput -buildfile build-linux.xml