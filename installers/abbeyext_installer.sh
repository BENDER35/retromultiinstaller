#!/bin/bash
pwddir=$(pwd)
../commonscripts/instalator.sh wget unrar default-jre
lang=$(locale | grep LANGUAGE | cut -d= -f2 | cut -d_ -f1)
if [ $lang == "es" ]; then
    gameindex="abadiaext"
    gameurl="http://www.abadiadelcrimenextensum.com/download/430/"
else
    gameindex="abbeyext"
    gameurl="http://www.abadiadelcrimenextensum.com/download/442/"
fi
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/javagames/$gameindex
wget -c $gameurl -O $gameindex.rar
unrar x -u $gameindex.rar
rm -f $gameindex.rar
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $gameindex
