#/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh git openjdk-14-jre
$pwddir/../commonscripts/createshortcuts.sh mindustry
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/javagames
$pwddir/../commonscripts/gitinstaller.sh https://github.com/Anuken/Mindustry mindustry