#!/bin/bash
pwddir=$(pwd)
toolname="xeniaedge"
user="has207"
repo="xenia-edge"
version=$(${pwddir}/../commonscripts/githubversion.sh ${user} ${repo})
arch=`uname -m`
url="https://github.com/has207/xenia-edge/releases/download/${version}/xenia_edge_linux.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}