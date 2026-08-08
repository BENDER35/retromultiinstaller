#!/bin/bash
arch_sistema=$(arch)
filename="../menus/\*.txt"
backtitle="Retro-multi-installer"
allsoft=$(cat ../menus/*.txt | grep -E "$arch_sistema|all" | grep -vi 'exit' | grep -vi 'menu' | cut -d" " -f2 | sort)
numitems=$(echo "$allsoft" | wc -l)
backtitle="Select some items ($numitems)"
pwddir=$(pwd)
rundir="../installers/"
suffix="_installer.sh"
opciones=$(echo "$allsoft" | while read line; do echo ${line/_installer.sh/}; echo ' < off'; done)
height=$(echo "$allsoft" | wc -l)
height=$((7+$height))
width=40
ejecutables=$(dialog --checklist $backtitle $height $width $height $opciones 2>&1 >/dev/tty)
numejecutables=$(echo $ejecutables | wc -w)
clear
if [ $numejecutables -eq 0 ]; then
    ../commonscripts/errorlast.sh "ERROR: No items selected."
    exit 1
fi
for ejecutable in $ejecutables; do
    instalador=$(echo $ejecutable | tr '[:upper:]' '[:lower:]')
    ${rundir}${instalador}${suffix}
done