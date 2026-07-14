#!/bin/bash
pwddir=$(pwd)
toolname="autofirma"
toolurl="https://firmaelectronica.gob.es/content/dam/firmaelectronica/descargas-software/autofirma19/Autofirma_Linux_Debian.zip"
$pwddir/../commonscripts/instalator.sh wget default-jre
#source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxutils/
wget $toolurl -O $toolname.zip
unzip -xu $toolname.zip
sudo dpkg -i autofirma_1_9.deb
sudo apt install -fy
#cd $pwddir
#$pwddir/../commonscripts/createshortcuts.sh $toolname
