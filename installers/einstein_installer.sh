#!/bin/bash
pwddir=$(pwd)
utilname="einstein"
$pwddir/../commonscripts/instalator.sh git cmake clang clang-format autoconf libx11-dev libglu1-mesa-dev libasound2-dev libxft-dev bison flex pulseaudio libpulse-dev build-essential
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxemus
$pwddir/../commonscripts/gitinstaller.sh https://github.com/pguyot/Einstein.git $utilname
cd $utilname
if [ ! -d "fltk" ]; then
    git clone https://github.com/fltk/fltk.git fltk
fi
if [ ! -d "newt64" ]; then
    git clone https://github.com/MatthiasWM/NEWT64.git newt64
fi
# -- Compile FLTK
cmake -S fltk -B fltk/build \
    -D FLTK_USE_SYSTEM_LIBJPEG=Off \
    -D FLTK_USE_SYSTEM_ZLIB=Off \
    -D FLTK_USE_SYSTEM_LIBPNG=Off \
    -D FLTK_BUILD_TEST=Off \
    -D FLTK_BUILD_GL=Off \
    -D CMAKE_BUILD_TYPE=Release
cmake --build fltk/build
# -- Compile newt64
cmake -S newt64 -B newt64/build \
    -D CMAKE_BUILD_TYPE=Release
cmake --build newt64/build
# -- Compile Einstein
cmake -S . -B build \
    -D CMAKE_BUILD_TYPE=Release
cmake --build build --target Einstein
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh $utilname
