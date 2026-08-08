#!/bin/bash
toolname="b-em"
toolurl='https://github.com/stardot/b-em.git'
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh git build-essential liballegro5.2 liballegro5-dev zlib1g zlib1g-dev libzstd1 libzstd-dev autoconf automake
$pwddir/../commonscripts/gitinstaller.sh ${toolurl}  ${toolname}
cd ${toolname}
./autogen.sh && ./configure && make
sudo make install
cd $pwddir/
$pwddir/../commonscripts/createshortcuts.sh $toolname