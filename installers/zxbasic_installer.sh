#/bin/bash
../commonscripts/instalator.sh python3 git
source ../commonscripts/makeopenchangetodir.sh /opt/linuxemus
../commonscripts/gitinstaller.sh https://github.com/boriel/zxbasic
sudo python3 setup.py install
