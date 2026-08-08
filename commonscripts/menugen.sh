#!/bin/bash
arch_sistema=$(arch)
if [ "$1" == "" ]; then
    title="Main Menu"
    filename="./menus/main.txt"
else
    title="$1"
    filename="./menus/$1.txt"
fi
backtitle="Retro-multi-installer"
height=$(cat "$filename" | grep -E "$arch_sistema|all|menu" | wc -l)
height=$((7+$height))
width=$(wc -L "$filename"|cut -d" " -f1)
width=$((9+$width))
opciones=$(grep -E "$arch_sistema|all|menu" "$filename" | cut -d" " -f2-)
dialog --backtitle $backtitle --menu "$title" $height $width $height $opciones  2>&1 >/dev/tty