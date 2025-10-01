#/bin/bash
pwddir=$(pwd)
toolindex="acedl"
setuppath="/opt/linuxemus/${toolindex}"
#downloadurl="https://roudoudou.com/ACE-DL/guyGEN.tar.gz" #non sdl3 available
downloadurl="https://roudoudou.com/ACE-DL/SRDEB.tar.gz"
$pwddir/../commonscripts/instalator.sh wget libsdl2-dev libsdl3-dev glibc-source
source $pwddir/../commonscripts/makeopenchangetodir.sh $setuppath
wget -c $downloadurl -O $toolindex.tar.gz -k -erobots=off -U mozilla 
tar -zxvf $toolindex.tar.gz
rm -f $toolindex.tar.gz
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolindex