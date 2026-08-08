#!/bin/bash
if [ -n "$1" ]; then
    ../commonscripts/instalator.sh git
    origin="$1"
    if [ -n "$2" ]; then
        destination="$2"
    else
        destination=$(echo "$1" | rev | cut -d"/" -f1 |rev)
    fi
    if [ -n "$3" ]; then
        options="$3"
    else
        options=""
    fi
    if [ -d "$destination" ]; then
        cd "$destination"
        GIT_TERMINAL_PROMPT=0 git pull
        if [ $? -ne 0 ]; then
            echo "fatal: NO git in $origin" > /tmp/rmierror.txt
            exit 1
        fi
    else
        GIT_TERMINAL_PROMPT=0 git clone $options $origin $destination
        if [ $? -ne 0 ]; then
            ../commonscripts/errorlast.sh "fatal: NOT found $origin"
            exit 1
        fi
    fi
else
    echo "ERROR: No parameters found."
    exit 1
fi