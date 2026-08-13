#!/bin/bash
pwddir=$(pwd)
toolname="rocksndiamonds"
${pwddir}/../commonscripts/instalator.sh git cmake build-essential libsdl2-dev libsdl2-image-dev libsdl2-mixer-dev libsdl2-net-dev libsdl2-ttf-dev
source ${pwddir}/../commonscripts/makeopenchangetodir.sh /opt/linuxgames
${pwddir}/../commonscripts/gitinstaller.sh https://github.com/tuero/rocksndiamonds ${toolname} "--recurse-submodules"
cd ${toolname}
sed -i '/project(/a add_compile_options(-fcommon)' CMakeLists.txt
mkdir -p build
cd build
#make clean
cmake -DCMAKE_C_FLAGS="-fcommon" -DCMAKE_BUILD_TYPE=Release ..
make -j$(nproc)
#sudo make install
cd ${pwddir}
${pwddir}/../commonscripts/createshortcuts.sh rocksndiamonds