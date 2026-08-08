#!/bin/bash
toolname="scrcpy"
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh git build-essential ffmpeg libsdl2-2.0-0 adb wget gcc git pkg-config meson ninja-build libsdl2-dev libavcodec-dev libavdevice-dev libavformat-dev libavutil-dev libswresample-dev libusb-1.0-0 libusb-1.0-0-dev
$pwddir/../commonscripts/gitinstaller.sh https://github.com/Genymobile/scrcpy $toolname
cd $toolname
./install_release.sh
