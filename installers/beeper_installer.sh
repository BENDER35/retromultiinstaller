#/bin/bash
# Activate internal speaker (beep)
sudo apt -y beep
sudo modprobe pcspkr
#todo comment pcspkr in /etc/modprobe.d/blacklist.conf 