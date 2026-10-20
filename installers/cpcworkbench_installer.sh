#!/bin/bash
pwddir=$(pwd)
toolname="cpcworkbench"
url="https://cpcworkbench.gradew.net/downloads/cpc-workbench-linux-x86_64.AppImage"
${pwddir}/../commonscripts/appimageinstaller.sh ${toolname} ${url}