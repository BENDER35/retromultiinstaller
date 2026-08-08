#!/bin/bash
pwddir=$(pwd)
toolname="shotcut"
version=$(${pwddir}/../commonscripts/sourceforgeversion.sh ${toolname})
arch=`uname -m`
url="https://sourceforge.net/projects/shotcut/files/v${version}/shotcut-linux-x86_64-${version}.AppImage/download"
../commonscripts/appimageinstaller.sh ${toolname} ${url}