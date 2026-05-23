#/bin/bash
toolname="xeniaedge"
version="882cd7e"
arch=`uname -m`
url="https://github.com/has207/xenia-edge/releases/download/${version}/xenia_edge_linux.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}