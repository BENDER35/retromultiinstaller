#/bin/bash
../commonscripts/instalator.sh wget unzip
../commonscripts/createshortcuts.sh godotenginemono
source ../commonscripts/makeopenchangetodir.sh /opt/linuxutils
if [ `uname -m` == "x86_64" ]; then
    wget -c https://downloads.tuxfamily.org/godotengine/3.2.3/mono/Godot_v3.2.3-stable_mono_x11_64.zip -O godot.zip
elif [ `uname -m` == "i686" ]; then
    wget -c https://downloads.tuxfamily.org/godotengine/3.2.3/mono/Godot_v3.2.3-stable_mono_x11_32.zip -O godot.zip
else
    echo "ERROR: Godot Engine does NOT support this architecture by the moment."
    sudo rm -f /usr/share/applications/godotenginemono.desktop
fi
unzip -xu godot.zip
mv Godot* godotenginemono
cd godotenginemono
mv Godot_* godotenginemono
rm -f ../godot.zip
