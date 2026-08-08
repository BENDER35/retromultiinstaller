#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh git default-jre
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/javagames
$pwddir/../commonscripts/gitinstaller.sh https://github.com/Anuken/Mindustry mindustry
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh mindustry