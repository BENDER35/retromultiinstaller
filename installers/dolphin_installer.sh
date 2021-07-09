#/bin/bash
../commonscripts/createshortcuts.sh dolphin
sudo apt install -y git build-essential cmake qtbase5-private-dev
git clone https://github.com/dolphin-emu/dolphin
cd dolphin
mkdir build
cd build
cmake .. -DENABLE_QT2=OFF
make
sudo make install
rm -f $HOME/.local/share/applications/dolphin-emu.desktop
#https://www.gamingonlinux.com/forum/topic/3247/
sudo cp -r ../Data/51-usb-device.rules /etc/udev/rules.d
sudo udevadm control --reload-rules