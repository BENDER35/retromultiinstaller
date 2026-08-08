#!/bin/bash
pwddir=$(pwd)
toolindex="acedl"
setuppath="/opt/linuxemus/${toolindex}"
#downloadurl="https://roudoudou.com/ACE-DL/guyGEN.tar.gz" #non sdl3 available
if [ `uname -m` == "x86_64" ]; then
    downloadurl="https://roudoudou.com/ACE-DL/SRDEB.tar.gz"
elif [ `uname -m` == "aarch64" ]; then
    downloadurl="https://roudoudou.com/ACE-DL/ARM.tar.gz"
fi
$pwddir/../commonscripts/instalator.sh wget libsdl2-dev libsdl3-dev glibc-source
source $pwddir/../commonscripts/makeopenchangetodir.sh $setuppath
wget -c $downloadurl -O $toolindex.tar.gz -k -erobots=off -U mozilla 
tar -zxvf $toolindex.tar.gz
rm -f $toolindex.tar.gz
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolindex