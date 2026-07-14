#!/bin/bash
pwddir=$(pwd)
echo ">>> Installing Blender..."
$pwddir/../commonscripts/instalator.sh blender wget
source $pwddir/../installers/ldrawpieces_installer.sh
echo ">>> Installing Import LDraw addon for Blender..."
wget -c https://github.com/TobyLobster/ImportLDraw/releases/download/1.1.11/importldraw1.1.11_for_blender_281.zip
mkdir -p $LDRAWHOME/software/blender/
mv importldraw1.1.11_for_blender_281.zip $LDRAWHOME/software/blender/