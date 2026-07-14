#!/bin/bash
#https://www.ghostscript.com/download/gxpsdnld.html
../commonscripts/instalator.sh wget
wget -c https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/download/gs9533/ghostxps-9.53.3-linux-x86_64.tgz
tar -zxvf ghostxps-9.53.3-linux-x86_64.tgz
sudo mv ghostxps-9.53.3-linux-x86_64/gxps-9533-linux-x86_64 /usr/local/bin/gxps
sudo chmod +x /usr/share/local/gxps
rm -f ghostxps-9.53.3-linux-x86_64.tgz