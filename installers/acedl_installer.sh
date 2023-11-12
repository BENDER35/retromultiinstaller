#/bin/bash
toolindex="acedl"
version="20231108"
setuppath="/opt/linuxemus/${toolindex}"
#http://www.roudoudou.com/ACE-DL/ACE_20231108_Linux_ubuntu.tar.gz
#downloadurl="http://www.roudoudou.com/ACE-DL/ACE_${version}_Linux_ubuntu.tar.gz"
downloadurl="http://www.roudoudou.com/ACE-DL/ACE_20231108_Linux_ubuntu.tar.gz"
../commonscripts/instalator.sh wget
../commonscripts/createshortcuts.sh $toolindex
source ../commonscripts/makeopenchangetodir.sh $setuppath
wget -c $downloadurl -O $toolindex.tar.gz -k -erobots=off -U mozilla 
tar -zxvf $toolindex.tar.gz
rm -f $toolindex.tar.gz