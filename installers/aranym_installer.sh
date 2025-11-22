#/bin/bash
toolname="aranym"
pwddir=$(pwd)
version="1.1.0"
if [ `uname -m` == "x86_64" ]; then
    arch="x86_64"
else
    $pwddir/../commonscripts/errorlast.sh "ERROR: ARAnyM does NOT support this architecture by the moment."
    exit 1
fi
$pwddir/../commonscripts/instalator.sh wget unzip
source ../commonscripts/makeopenchangetodir.sh /opt/appimages

wget https://github.com/aranym/aranym/releases/download/ARANYM_1_1_0/ARAnyM-${version}-x86_64.AppImage -O $toolname.AppImage
chmod +x $toolname.AppImage
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolname
version="1.4"
mkdir -p $HOME/.aranym
cd $HOME/.aranym
wget https://downloads.sourceforge.net/project/emutos/emutos/${version}/emutos-512k-${version}.zip -O emutos.zip
unzip emutos.zip emutos-512k-${version}/etos512es.img -d $HOME/.aranym/
mv -f emutos-512k-${version}/etos512es.img emutos-aranym.img
rmdir emutos-512k-${version}
rm -f emutos.zip
