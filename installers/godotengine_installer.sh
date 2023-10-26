#/bin/bash
../commonscripts/instalator.sh wget unzip
../commonscripts/createshortcuts.sh godotengine
source ../commonscripts/makeopenchangetodir.sh /opt/linuxutils/godotengine
if [ `uname -m` == "x86_64" ]; then
    wget -c https://downloads.tuxfamily.org/godotengine/3.2.3/Godot_v3.2.3-stable_x11.64.zip -O godot.zip
elif [ `uname -m` == "i686" ]; then
    wget -c https://downloads.tuxfamily.org/godotengine/3.2.3/Godot_v3.2.3-stable_x11.32.zip -O godot.zip
else
    echo "ERROR: Godot Engine does NOT support this architecture by the moment."
    sudo rm -f /usr/share/applications/godotengine.desktop
fi
unzip -xu godot.zip
mv Godot* godotengine
rm -f godot.zip
