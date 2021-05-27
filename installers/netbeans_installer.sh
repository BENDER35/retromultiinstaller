#/bin/bash
toolname="netbeans"
toolurl="https://ftp.cixug.es/apache/netbeans/netbeans/12.0/Apache-NetBeans-12.0-bin-linux-x64.sh"
../commonscripts/createshortcuts.sh $toolname
sudo apt -y install wget openjdk-16-jdk
wget $toolurl -O $toolname.sh
chmod +x $toolname.sh
./$toolname.sh
rm -f $toolname.zip