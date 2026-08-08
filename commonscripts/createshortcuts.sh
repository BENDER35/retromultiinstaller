#!/bin/bash
# add "desktop-file-utils" package instalation, is required to run "update-desktop-database"
$pwddir/../commonscripts/instalator.sh desktop-file-utils
if [ -n "$1" ]; then
    if [ -n "$2" ]; then
        sudo mkdir -p "$2"
        sudo chmod a+rwx "$2"
        sudo mkdir -p "$2/$1"
        sudo chmod a+rwx "$2/$1"
        cp -rpfu "$1/*" "$2/$1/." && rm -rf "$1"
    fi
    pathdesktop="../shotcuts/usr/share/applications/$1.desktop"
    pathmenu="../shotcuts/etc/xdg/menus/applications-merged/$1.menu"
    pathpixmap="../shotcuts/usr/share/pixmaps/$1.png"
    pathbin=$(grep -m 1 "Path=" $pathdesktop | cut -d= -f2)
    execbin=$(grep -m 1 "Exec=" $pathdesktop | cut -d= -f2 | cut -d" " -f1)
    # add route if pathbin exists and execbin is just the filename
    if [[ -n "$pathbin" && "$execbin" != */* ]]; then
        excluidos="wine env"
        if ! [[ " $excluidos " =~ " $execbin " ]]; then
            execbin="$pathbin/$execbin"
        fi
    fi
    if command -v "$execbin" >/dev/null 2>&1; then
        echo "Find command $execbin ..."
        sudo cp -f "$pathdesktop" /usr/share/applications/
        sudo mkdir -p /etc/xdg/menus/applications-merged
        if [ -f "$pathmenu" ]; then
            sudo cp -f "$pathmenu" /etc/xdg/menus/applications-merged/
        fi
        if [ -f "$pathpixmap" ]; then
            sudo cp -f "$pathpixmap" /usr/share/pixmaps/
        fi
        categories=$(ls -1 ../shotcuts/usr/share/desktop-directories/ | cut -d"." -f1)
        for category in $categories; do
            if [ ! -f "/usr/share/desktop-directories/$category.directory" ]; then
                echo "SUCCESS: $category category NOW exists!"
                sudo cp -f ../shotcuts/usr/share/desktop-directories/$category.directory /usr/share/desktop-directories/$category.directory
                sudo cp -f ../shotcuts/usr/share/pixmaps/$category.png /usr/share/pixmaps/
            fi
        done
        sudo update-desktop-database
        xdg-desktop-menu forceupdate --mode system
    else
        ../commonscripts/errorlast.sh "ERROR: No exec found."
        exit 1
    fi
else
    ../commonscripts/errorlast.sh "ERROR: No parameters found."
    exit 1
fi