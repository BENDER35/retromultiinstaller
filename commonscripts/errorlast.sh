#!/bin/bash
if [ -n "$1" ]; then
    echo "$1" | tee -a /tmp/rmierror.txt
else
    echo "ERROR: No parameters found in $(basename \"$0\")."
fi
exit 1