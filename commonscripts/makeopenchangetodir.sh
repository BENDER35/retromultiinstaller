#!/bin/bash
if [ -n "$1" ]; then
    sudo mkdir -p "$1"
    sudo chmod 777 "$1"
    cd "$1"
else
    $pwddir/../commonscripts/errorlast.sh "ERROR: Which DIR?"
    exit 1
fi