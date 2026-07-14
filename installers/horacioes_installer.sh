#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxgames
wget -c t https://computeremuzone.com/pc/horacio_linux.tar.gz
tar zxvf horacio_linux.tar.gz
mv -f horacio-2.0 horacioes
rm -f horacio_linux.tar.gz
cd 
$pwddir/../commonscripts/createshortcuts.sh horacioes