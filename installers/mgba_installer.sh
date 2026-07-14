#!/bin/bash
tool="mgba"
../commonscripts/instalator.sh mgba-qt
sudo rm -f /usr/share/applications/io.mgba.mGBA.desktop
../commonscripts/createshortcuts.sh ${tool}