#/bin/bash
version="7.3.3635.14-1"
if [ `uname -m` == "x86_64" ]; then
    arch="amd64"
elif [ `uname -m` == "aarch64" ]; then
    arch="arm64"
elif [ `uname -m` == "armv7l" ]; then
    arch="amdhf"
else
    $pwddir/../commonscripts/errorlast.sh "ERROR: '$0' doen't support this architecture by the moment."
    exit
fi
../commonscripts/instalator.sh wget
wget -c https://downloads.vivaldi.com/stable/vivaldi-stable_${version}_${arch}.deb -O vivaldi.deb
sudo dpkg -i vivaldi.deb
sudo apt install -fy