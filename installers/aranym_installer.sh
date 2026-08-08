#!/bin/bash
toolname="aranym"
version="1.1.0"
url="https://github.com/aranym/aranym/releases/download/ARANYM_1_1_0/ARAnyM-${version}-x86_64.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}
version="1.4"
mkdir -p $HOME/.aranym
cd $HOME/.aranym
wget https://downloads.sourceforge.net/project/emutos/emutos/${version}/emutos-512k-${version}.zip -O emutos.zip
unzip emutos.zip emutos-512k-${version}/etos512es.img -d $HOME/.aranym/
mv -f emutos-512k-${version}/etos512es.img emutos-aranym.img
rmdir emutos-512k-${version}
rm -f emutos.zip
