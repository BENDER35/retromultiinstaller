#/bin/bash
../commonscripts/instalator.sh wget openjdk-14-jre
wget -c https://downloads.sourceforge.net/project/ganttproject/ganttproject-2.8.10/ganttproject_2.8.10-r2364-1_all.deb -O ganttproject.deb
sudo dpkg -i ganttproject.deb
sudo apt install -fy
rm -f ganttproject.deb