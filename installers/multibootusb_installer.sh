#/bin/bash
toolname="multibootusb"
toolurl="https://github.com/mbusb/multibootusb"
#../commonscripts/createshortcuts.sh $toolname
sudo apt install -y git
sudo apt install -y libxcb-randr0-dev libxcb-xtest0-dev libxcb-xinerama0-dev libxcb-shape0-dev libxcb-xkb-dev
sudo apt install -y python3-distutils
git clone $toolurl $toolname
cd $toolname
chmod +x ./install.py
sudo ./install.py
