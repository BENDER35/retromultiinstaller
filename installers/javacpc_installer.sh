#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget unzip default-jre
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/javaemus/javacpc
wget -c https://downloads.sourceforge.net/project/javacpc/JavaCPC%20Desktop/JavaCPC_Desktop_3.0.2.zip -O javacpc.zip
unzip -xu javacpc.zip
rm -f javacpc.zip
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh javacpc