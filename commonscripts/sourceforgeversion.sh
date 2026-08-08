#!/bin/bash
# $1: project
pwddir=$(pwd)
$pwddir/../commonscripts/instalator.sh jq &> /dev/null
url_best="https://sourceforge.net/projects/${1}/best_release.json"
latestversionurl=$(curl -s "${url_best}" | grep -o '"filename": "[^"]*' | awk -F'"' '{print $4}' | grep -oE '[0-9]+(\.[0-9]+)+' | head -n 1)
echo "$latestversionurl"