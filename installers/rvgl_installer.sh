#!/bin/bash
echo ">>> Installing RVGL Revolt remake..."
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh python3
$pwddir/../commonscripts/createshortcuts.sh rvgl
wget -c https://rvgl.re-volt.io/downloads/install_rvgl.py
python3 ./install_rvgl.py install
rm -f $HOME/.local/share/applications/RVGL.desktop
cd $pwddir/
source $pwddir/../commonscripts/makeopenchangetodir.sh /opt/linuxgames/rvgl