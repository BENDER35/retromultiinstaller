#/bin/bash
pwddir=$(pwd)
toolname="autofirma"
toolurl="https://firmaelectronica.gob.es/content/dam/firmaelectronica/descargas-software/AutoFirma_Linux_Debian.zip"
$pwddir/../commonscripts/instalator.sh wget default-jre
#source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxutils/
wget $toolurl -O $toolname.zip
unzip -xu $toolname.zip
sudo dpkg -i AutoFirma_1_8_3.deb
sudo apt install -f
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname
