#/bin/bash
toolindex="acedl"
setuppath="/opt/linuxemus/${toolindex}"
downloadurl="http://www.roudoudou.com/ACE-DL/ACE_Christmas_Linux.tar.gz"
../commonscripts/instalator.sh wget libsdl2-dev
../commonscripts/createshortcuts.sh $toolindex
source ../commonscripts/makeopenchangetodir.sh $setuppath
wget -c $downloadurl -O $toolindex.tar.gz -k -erobots=off -U mozilla 
tar -zxvf $toolindex.tar.gz
rm -f $toolindex.tar.gz