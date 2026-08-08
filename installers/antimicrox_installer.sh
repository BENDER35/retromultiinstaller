#!/bin/bash
../commonscripts/instalator.sh git build-essential  g++ cmake extra-cmake-modules qt6-base-dev qt6-tools-dev-tools libqt6core5compat6-dev qt6-tools-dev libsdl2-dev libxi-dev libxtst-dev libx11-dev itstool gettext ninja-build linguist-qt6
../commonscripts/gitinstaller.sh https://github.com/AntiMicroX/antimicroX antimicrox
cd antimicrox
git pull
mkdir build
cd build
cmake ..
cmake --build .
sudo make install
