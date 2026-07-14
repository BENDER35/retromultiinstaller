#!/bin/bash
#https://blog.cursosdedesarrollo.com/posts/post-021/
pwddir=$(pwd)
nvirt=$(egrep -c '(vmx|svm)' /proc/cpuinfo)
if [ "$nvirt" == "0" ]; then
    $pwddir/../commonscripts/errorlast.sh "ERROR: Virtualization not supported"
    exit 1
else
    $pwddir/../commonscripts/instalator.sh cpu-checker
    kvmexist=$(sudo kvm-ok | grep '/dev/kvm exist' | wc -l)
    if [ "$kvmexist" == "0" ]; then
        $pwddir/../commonscripts/errorlast.sh "ERROR: KVM not available."
        error 1
    else
        $pwddir/../commonscripts/instalator.sh qemu-kvm libvirt-daemon-system libvirt-clients bridge-utils virt-manager
        libvitdenabled=$(systemctl status libvirtd | grep enabled | wc -l)
        if [ "$libvitdenabled" == "0" ]; then
            $pwddir/../commonscripts/errorlast.sh "ERROR: Virtd NOT enabled."
            error 1
        else
            usermod -aG libvirt $USER
            usermod -aG kvm $USER
        fi
    fi
fi