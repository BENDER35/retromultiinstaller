#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh fuse-emulator-gtk fuse-emulator-utils spectrum-roms
$pwddir/../commonscripts/createshortcuts.sh fuse-gtk