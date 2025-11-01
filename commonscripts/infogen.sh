#/bin/bash
if [ $2 -eq 0 ]; then
    filename="../txtinfo/$1.txt"
    texto="'$1' installed."
    title="Success!"
else
    filename="../txterror/$1.txt"
    texto="\Z1ERROR: '$1' NOT installed.\Zn"
    title=">>> ERROR <<<"
fi
if [ -f $filename ]; then
    texto=$(cat $filename)
    height=$(wc -l "$filename"|cut -d" " -f1)
    height=$((6+$height))
    width=$(wc -L "$filename"|cut -d" " -f1)
    width=$((6+$width))
else
    height=5
    width=${#texto}
    width=$((7+$width))
fi
dialog --title "$title" --colors --msgbox "$texto" $height $width
