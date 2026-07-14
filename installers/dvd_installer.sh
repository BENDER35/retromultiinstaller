#!/bin/bash
if [ -d "/usr/lib/libdvd-pkg" ]; then
    sudo dpkg-reconfigure libdvd-pkg
else
    ../commonscripts/instalator.sh libdvd-pkg
fi
