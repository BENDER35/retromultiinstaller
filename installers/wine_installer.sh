#/bin/bash
if [[ `uname -m` =~ .*x86.* ]]; then
    sudo apt install -y wine
    sudo apt install -y wine-stable
    sudo dpkg --add-architecture i386 && sudo apt-get -y update && sudo apt -y install wine32
else
    echo "ERROR: Wine is only supported by x86 or x86_64 architectures."
    echo `uname -m`
fi