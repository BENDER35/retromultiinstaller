#!/bin/bash
toolname="rpcs3"
pwddir=$(pwd)
arch=`uname -m`
url="https://github.com/RPCS3/rpcs3-binaries-linux/releases/download/build-b41b10a031f5e5070f52e20b8228ff4f4d389ebf/rpcs3-v0.0.40-19397-b41b10a0_linux64.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}