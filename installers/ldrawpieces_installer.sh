#!/bin/bash
pwddir=$(pwd)
LDRAWHOME="/opt/ldraw"
LDRAWTMP="/tmp/ldraw"
APPSMERGED=$HOME/.config/menus/applications-merged
DESKTOPDIR=$HOME/.local/share/desktop-directories
DESKTOPPATH=$(xdg-user-dir DESKTOP)
DESKTOPPATHTENTE=$DESKTOPPATH/Tente_Lego
FIRSTSUDOUSER=$(grep sudo /etc/group | head -1 | cut -d ":" -f4)

echo ">>> Creating all folders we need"
for f in $LDRAWHOME $APPSMERGED $DESKTOPDIR; do
    sudo mkdir -p $f
    sudo chmod a+w $f
    sudo chown -R $FIRSTSUDOUSER f
    echo "Creado $f"
done

$pwddir/../installers/wine_installer.sh
$pwddir/../installers/compress_installer.sh
$pwddir/../commonscripts/instalator.sh git wget

echo ">>> Installing TENTE 3D pieces"
$pwddir/../commonscripts/gitinstaller.sh https://gitlab.com/cpcbegin/tenteldrawpieces $LDRAWHOME/tente
echo ">>> Installing Exin Castillos 3D pieces"
$pwddir/../commonscripts/gitinstaller.sh https://gitlab.com/cpcbegin/ldraw_exincastillos $LDRAWHOME/exincastillos
echo ">>> Installing LEGO 3D pieces"
$pwddir/../commonscripts/gitinstaller.sh https://github.com/pybricks/ldraw $LDRAWHOME/lego

echo ">>> Installing example 3D models"
$pwddir/../commonscripts/gitinstaller.sh https://gitlab.com/cpcbegin/tentemodels $LDRAWHOME/models
