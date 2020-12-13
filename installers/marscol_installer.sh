#/bin/bash
../commonscripts/createshortcuts.sh marscol
source ../commonscripts/makeopenchangetodir.sh /opt/linuxgames/MarsColonial
sudo apt install -y wget openjdk-8-jre
wget -c https://downloads.sourceforge.net/project/marscolonial/Linux/MarsColonial-Linux.zip?dl=1 -O marscol.tar.gz
unzip -xu marscol.tar.gz
#rm -f marscol.tar.gz