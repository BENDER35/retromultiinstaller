#!/bin/bash
# $1: label software
# $2: errorcode
errorfile="/tmp/rmierror.txt"
numerrorlines=$(cat $errorfile |wc -l)
if [ $2 -eq 0 ]; then
    filename="../txtinfo/$1.txt"
    texto="'$1' installed."
    title="Success!"
else
    filename="../txterror/$1.txt"
    title="\Z1ERROR in '$1' !!!\Zn"
    if [ $numerrorlines -eq 0 ]; then
        texto="\Z1Undefined error!!!\Zn"
    else
        texto=$(cat $errorfile)
    fi
fi
if [ -f $filename ]; then
    texto=$(cat $filename)
fi
height=$(echo "$texto"|wc -l)
height=$((5+$height))
width=$(echo "$texto"|wc -L)
width=$((5+$width))
dialog --title "$title" --colors --msgbox "$texto" $height $width
