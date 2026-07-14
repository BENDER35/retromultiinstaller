#!/bin/bash
# https://vscode.download.prss.microsoft.com/dbazure/download/stable/258e40fedc6cb8edf399a463ce3a9d32e7e1f6f3/code_1.100.3-1748872405_amd64.deb
tinytoolname="vscode"
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh git wget
wget https://vscode.download.prss.microsoft.com/dbazure/download/stable/258e40fedc6cb8edf399a463ce3a9d32e7e1f6f3/code_1.100.3-1748872405_amd64.deb -O ${tinytoolname}.deb
sudo dpkg -i ${tinytoolname}.deb
sudo apt install -yf