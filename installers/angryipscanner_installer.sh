#/bin/bash
#https://github.com/angryip/ipscan/
../commonscripts/instalator.sh wget default-jre
version=3.9.3
toolname=ipscan
arch=`uname -m`
if [ $arch == "x86_64" ]; then
    downloadurl="https://github.com/angryip/ipscan/releases/download/${version}/ipscan_${version}_amd64.deb"
elif [ $arch == "aarch64" ]; then
    downloadurl="https://github.com/angryip/ipscan/releases/download/${version}/ipscan_${version}_all.deb"
elif [ $arch == "armv7l" ]; then
    downloadurl="https://github.com/angryip/ipscan/releases/download/${version}/ipscan_${version}_all.deb"
else
    ../commonscripts/errorlast.sh "ERROR: 'angryipscanner' does NOT support this architecture by the moment."
    exit
fi

wget -c ${downloadurl} -O ${toolname}.deb
sudo dpkg -i ${toolname}.deb
sudo apt install -fy
