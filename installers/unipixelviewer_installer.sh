#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget unzip default-jre
lang=$(locale | grep LANGUAGE | cut -d= -f2 | cut -d_ -f1)
utilindex="unipixelviewer"
utilurl="http://cpc-live.com/data/UniPixelViewer.zip"
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/javaemus/$utilindex
wget -c $utilurl -O $utilindex.zip
unzip -xu $utilindex.zip
rm -f $utilindex.zip
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $utilindex