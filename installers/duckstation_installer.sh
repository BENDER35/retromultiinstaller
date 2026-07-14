#!/bin/bash
pwddir=$(pwd)
toolname="duckstation"
url="https://github.com/stenzek/duckstation/releases/download/latest/duckstation-qt-x64.AppImage"
../commonscripts/appimageinstaller.sh ${toolname} ${url}