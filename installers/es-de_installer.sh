#!/bin/bash
toolname="es-de"
if [ `uname -m` == "x86_64" ]; then
    url="https://gitlab.com/es-de/emulationstation-de/-/package_files/246875981/download"
elif [ `uname -m` == "aarch64" ]; then
    url="https://gitlab.com/es-de/emulationstation-de/-/package_files/248914983/download"
else
    ../commonscripts/errorlast.sh "ERROR: EmulationStation Desktop Edition does NOT support this architecture by the moment."
    exit 1
fi
../commonscripts/appimageinstaller.sh ${toolname} ${url}