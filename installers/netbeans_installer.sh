#/bin/bash
toolname="netbeans"
toolurl="https://archive.apache.org/dist/netbeans/netbeans-installers/14/Apache-NetBeans-14-bin-linux-x64.sh"
../commonscripts/createshortcuts.sh $toolname
sudo apt -y install wget openjdk-16-jdk
wget $toolurl -O $toolname.sh
chmod +x $toolname.sh
./$toolname.sh
rm -f $toolname.zip
