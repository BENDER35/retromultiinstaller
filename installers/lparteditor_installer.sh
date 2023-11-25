#/bin/bash
toolname="ldparteditor"
../commonscripts/instalator.sh git build-essential ant openjdk-17-jre
../commonscripts/createshortcuts.sh $toolname
source ../commonscripts/makeopenchangetodir.sh /opt/ldraw/software
../commonscripts/gitinstaller.sh https://github.com/nilsschmidt1337/ldparteditor $toolname
cd $toolname
ant -noinput -buildfile build-linux.xml