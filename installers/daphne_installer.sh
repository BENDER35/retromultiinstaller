#/bin/bash
tool="daphne"
pwddir=$(pwd)
version="1.1.0"
if [ `uname -m` == "x86_64" ]; then
    arch="x86_64"
else
    $pwddir/../commonscripts/errorlast.sh "ERROR: Daphne does NOT support this architecture by the moment."
    exit 1
fi
$pwddir/../commonscripts/instalator.sh git build-essential libsdl-dev libglew-dev libvorbis-dev libsdl-image1.2-dev libsdl-ttf2.0-dev
source ../commonscripts/makeopenchangetodir.sh /opt/linuxemus
$pwddir/../commonscripts/gitinstaller.sh https://github.com/DavidGriffith/daphne $tool
cd $tool
cd src/vldp2
./configure --disable-accel-detect
make -f Makefile.linux_x64
cd ../game/singe
make -f Makefile.linux_x64
cd ../..
ln -s Makefile.vars.linux_x64 Makefile.vars
make
cd ..
mkdir -p ~/.daphne
mkdir -p ~/.daphne/vldp_dl
cp -a pics sound ~/.daphne/