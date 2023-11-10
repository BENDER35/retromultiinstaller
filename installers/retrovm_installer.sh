#/bin/bash
toolindex="retrovm"
version="2.1.10"
../commonscripts/instalator.sh wget
if [ `uname -m` == "x86_64" ]; then
    downloadurl="https://static.retrovm.org/release/$version/RetroVirtualMachine.$version.Linux.x64.deb"
    ../commonscripts/createshortcuts.sh $toolindex
    echo "Instaling RVM for 64 bits..."
elif [ `uname -m` == "i686" ]; then
    downloadurl="https://retrovirtualmachine.ams3.digitaloceanspaces.com/release/beta1/linux/x86/RetroVirtualMachine.2.0.beta-1.r7.linux.x86.deb"
    ../commonscripts/createshortcuts.sh $toolindex
    echo "Instaling RVM for 32 bits.."
else
    echo "ERROR: RVM doen't support this architecture by the moment."
    exit
fi
wget -c $downloadurl -O $toolindex.deb
sudo dpkg -i $toolindex.deb
sudo apt install -yf
rm -f $toolindex.deb
../commonscripts/createshortcuts.sh rvm
