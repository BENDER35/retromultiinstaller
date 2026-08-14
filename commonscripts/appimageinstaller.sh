#!/bin/bash
# $1: toolname
# $2: url
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh wget unzip fuse libfuse2t64
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/appimages
# Verificamos si la URL existe y responde OK (200)
if wget --spider -q "${2}"; then
    # Solo si existe, descargamos al archivo temporal
    if wget -q "${2}" -O "${1}.AppImage.tmp"; then
        mv "${1}.AppImage.tmp" "${1}.AppImage"
    else
        echo "Error: Falló la descarga de la URL." >&2
        rm -f "${1}.AppImage.tmp"
        exit 1
    fi
else
    # Si da 404 u otro error, se imprime en stderr y no se toca el archivo original
    echo "'${2}'\nError 404: URL NO disponible. Se conserva el archivo actual si existe." >&2
    exit 1
fi
chmod +x ${1}.AppImage
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/appimages/${1}.AppImage.home
cd $pwddir
$pwddir/../commonscripts/createshortcuts.sh ${1}
