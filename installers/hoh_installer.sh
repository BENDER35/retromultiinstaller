#/bin/bash
gamename="headoverheels"
echo ">>> Installing Head over hells remake..."
../commonscripts/instalator.sh build-essential git cmake 
echo $gamename
../commonscripts/createshortcuts.sh $gamename
source ../commonscripts/makeopenchangetodir.sh /opt/linuxgames
../commonscripts/gitinstaller.sh https://github.com/dougmencken/HeadOverHeels $gamename
cd $gamename
chmod +x ./linux-build.sh
./linux-build.sh