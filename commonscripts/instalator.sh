#!/bin/bash
comando="sudo apt -y install"
if [[ "$#" -gt 0 ]]; then
    for param in "$@"; do
        $comando $param 2>/dev/null
    done
else
    echo "ERROR: No parameters found." > /tmp/rmierror.txt
    exit 1
fi