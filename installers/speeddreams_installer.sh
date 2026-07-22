#!/bin/bash
toolname="speeddreams"
pwddir=$(pwd)
${pwddir}/../commonscripts/instalator.sh wget unzip
if [ `uname -m` == "x86_64" ]; then
    url="https://files.speed-dreams.net/public/0fac144cd486607b52864ece2d3e513b"
elif [ `uname -m` == "aarch64" ]; then
    url="https://files.speed-dreams.net/public/1465774739f4d25a8dd461143274c413"
elif [ `uname -m` == "armhf" ]; then
    url="https://files.speed-dreams.net/public/73b0dcda92d9d95897620b5d787c1791"
else
    ../commonscripts/errorlast.sh "ERROR: RVM doen't support this architecture by the moment."
    exit
fi
../commonscripts/appimageinstaller.sh ${toolname} ${url}
