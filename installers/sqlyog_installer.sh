#!/bin/bash
pwddir=$(pwd)
toolname="sqlyog"
toolurl="https://s3.amazonaws.com/SQLyog_Community/SQLyog+13.1.5/SQLyog-13.1.5-0.x86Community.exe"
$pwddir/../commonscripts/instalator.sh wget
$pwddir/../installers/wine_installer.sh
source ../commonscripts/makeopenchangetodir.sh $pathdest
wget $toolurl -O $toolname.exe
wine ./$toolname.exe
cd $pwddir/
$pwddir/../commonscripts/createshortcuts.sh $toolname