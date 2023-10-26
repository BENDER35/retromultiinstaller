#/bin/bash
../commonscripts/instalator.shgit build-essential make libsfml-dev python3
../commonscripts/createshortcuts.sh smkclone
source ../commonscripts/makeopenchangetodir.sh /opt/linuxgames
git clone https://github.com/vmbatlle/super-mario-kart smkclone
cd smkclone/src
make -j8 release
