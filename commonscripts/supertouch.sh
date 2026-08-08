#!/bin/bash
if [ -n "$1" ]; then
    if [ -n "$2" ]; then
        sudo mkdir -p "$2"
        touch "$2/$1"
        exit 0
    fi
fi
echo "ERROR: No parameters found."
exit 1
