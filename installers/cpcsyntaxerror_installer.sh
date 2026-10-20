#!/bin/bash
pwddir=$(pwd)
toolindex="cpcsyntaxerror"
downloadurl="https://github.com/WacKEDmaN/CPCSyntaxError"
setuppath="/opt/linuxemus/"
${pwddir}/../commonscripts/instalator.sh cmake ninja-build pkg-config libsdl2-dev libgl-dev
source ${pwddir}/../commonscripts/makeopenchangetodir.sh ${setuppath}
${pwddir}/../commonscripts/gitinstaller.sh ${downloadurl} ${toolindex}
cd ${toolindex}
cmake -S . -B build -G Ninja
cmake --build build
#./build/cpcse
cd ${pwddir}
${pwddir}/../commonscripts/createshortcuts.sh ${toolindex}