#!/bin/bash
pwddir=$(pwd)
toolindex="freeplane"
version=$(${pwddir}/../commonscripts/sourceforgeversion.sh ${toolindex})
toolpath="/opt/javautils/"
toolurl="https://downloads.sourceforge.net/project/freeplane/freeplane%20stable/freeplane_bin-${version}.zip?ts=gAAAAABlaPQU6FXDJbL6lmxQoa17x9E7SRhZSsiE1dkg91FmrX2WEsy08MGnE-2r1bdjsAS5h2i6c4Eco9ID88tn5VS4v8vJYw%3D%3D&r=https%3A%2F%2Fsourceforge.net%2Fprojects%2Ffreeplane%2Ffiles%2Ffreeplane%2520stable%2Ffreeplane_bin-${version}.zip"
$pwddir/../commonscripts/instalator.sh wget unzip default-jre
source ../commonscripts/makeopenchangetodir.sh $toolpath
wget -c $toolurl -O $toolindex.zip
unzip -xu $toolindex.zip
chmod +x $toolpath/$toolindex/$toolindex.sh
rm -f $toolindex.zip
mv $toolindex-$version $toolindex
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $toolindex