#!/bin/bash
pwddir=$(pwd)
toolname="silux"
url="https://github.com/rcv11x/silux/releases/latest/download/silux-x86_64.AppImage"
${pwddir}/../commonscripts/appimageinstaller.sh ${toolname} ${url}