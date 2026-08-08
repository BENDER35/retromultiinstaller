#!/bin/bash
../commonscripts/instalator.sh wget
wget -c https://sunflower-fm.org/pub/sunflower-0.4.62-3.all.deb -O sunflower.deb
sudo dpkg -i sunflower.deb
sudo apt install -fy
rm sunflower.deb
# from source
#../commonscripts/instalator.sh git python3-gi python3-chardet gir1.2-gtk-3* gir1.2-notify* gir1.2-gdkpixbuf* gir1.2-vte-2.* gir1.2-glib-2* gir1.2-pango-1*
#../commonscripts/gitinstaller.sh https://gitlab.com/MeanEYE/Sunflower sunflower
#cd sunflower
#python3 ./setup.py build
#sudo python3 ./setup.py install
##pip install pygobject chardet
##rehash