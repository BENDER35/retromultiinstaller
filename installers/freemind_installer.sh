#/bin/bash
gameindex="freemind"
gamepath="/opt/javautils/freemind"
gameurl="https://downloads.sourceforge.net/project/freemind/freemind/1.0.1/freemind-bin-max-1.0.1.zip?ts=1617449004&r=https%3A%2F%2Fsourceforge.net%2Fprojects%2Ffreemind%2Ffiles%2Ffreemind%2F1.0.1%2Ffreemind-bin-max-1.0.1.zip"
../commonscripts/instalator.sh wget unzip openjdk-14-jre
../commonscripts/createshortcuts.sh $gameindex
source ../commonscripts/makeopenchangetodir.sh $gamepath
wget -c $gameurl -O $gameindex.zip
unzip -xu $gameindex.zip
chmod +x $gamepath/freemind.sh
rm $gameindex.zip