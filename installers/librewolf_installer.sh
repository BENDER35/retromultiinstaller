#!/bin/bash
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh extrepo
sudo extrepo enable librewolf
$pwddir/../installers/updateos_installer.sh
$pwddir/../commonscripts/instalator.sh librewolf