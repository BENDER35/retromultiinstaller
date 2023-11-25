#/bin/bash
#https://www.linuxadictos.com/tanks-videojuego-clasico-linux.html
toolname="xcpc"
toolurl="https://gitlab.com/ponceto/xcpc"
setuppath="/opt/linuxemus"
initialpath=$PWD
../commonscripts/instalator.sh git build-essential xorg-dev autoconf automake libtool autoconf-archive zlib1g-dev libbz2-dev libgtk-3-dev libmotif-dev
source ../commonscripts/makeopenchangetodir.sh $setuppath
../commonscripts/gitinstaller.sh $toolurl $toolname
cd $toolname
cp -rp 
autoreconf -v -i -f
./configure --prefix=$setuppath/$toolname
make -j$(nproc)
sudo make install
cd $initialpath
../commonscripts/createshortcuts.sh $toolname