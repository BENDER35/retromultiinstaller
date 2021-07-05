#/bin/bash
toolname="multibootusb"
toolurl="https://github.com/mbusb/multibootusb"
#../commonscripts/createshortcuts.sh $toolname
sudo apt install -y git
git clone $toolurl $toolname
cd $toolname
chmod +x ./install.py
sudo ./install.py