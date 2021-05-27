#/bin/bash
toolname="eclipse"
toolurl="https://ftp.acc.umu.se/mirror/eclipse.org/oomph/epp/2021-03/R/eclipse-inst-jre-linux64.tar.gz"
../commonscripts/createshortcuts.sh $toolname
sudo apt -y install wget openjdk-16-jdk
wget $toolurl -O $toolname.tar.gz
tar -zxvf $toolname.tar.gz
cd eclipse-installer
./eclipse-inst