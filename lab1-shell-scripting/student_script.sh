#!/bin/bash
# var 4
# ./check.sh 4 student_script.sh

if [ $# -ne 2 ]; then
    echo "Usage: $0 <directory_path> <prefix_string>" >&2
    exit 1
fi

directory="$1"
filename="$2"

if [ ! -d "$directory" ]; then
    exit 1
fi

find "$directory" -type f -name "${filename}*" -printf "%A@\t%p\r\n" | \
    sort -rn | \
    cut -f2-