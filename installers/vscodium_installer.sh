#!/bin/bash
# https://vscode.download.prss.microsoft.com/dbazure/download/stable/258e40fedc6cb8edf399a463ce3a9d32e7e1f6f3/code_1.100.3-1748872405_amd64.deb
release="1.100.33714"
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh git wget
wget https://github.com/VSCodium/vscodium/releases/download/${release}/codium_${release}_amd64.deb -O codium.deb
sudo dpkg -i codium.deb
sudo apt install -f 