#/bin/bash
if [ -d "/usr/lib/libdvd-pkg" ]; then
    sudo dpkg-reconfigure libdvd-pkg
else
    sudo apt install -y libdvd-pkg
fi
