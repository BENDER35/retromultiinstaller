#!/bin/bash
# Activate internal speaker (beep)
../commonscripts/instalator.sh beep
sudo modprobe pcspkr
#todo comment pcspkr in /etc/modprobe.d/blacklist.conf 