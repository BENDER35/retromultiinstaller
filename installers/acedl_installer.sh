#/bin/bash
toolindex="acedl"
setuppath="/opt/linuxemus/${toolindex}"
downloadurl="https://roudoudou.com/ACE-DL/guyGEN.tar.gz"
../commonscripts/instalator.sh wget libsdl2-dev glibc-source
../commonscripts/createshortcuts.sh $toolindex
source ../commonscripts/makeopenchangetodir.sh $setuppath
wget -c $downloadurl -O $toolindex.tar.gz -k -erobots=off -U mozilla 
tar -zxvf $toolindex.tar.gz
rm -f $toolindex.tar.gz