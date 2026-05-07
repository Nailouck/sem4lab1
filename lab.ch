#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Error: invalid argument"
    echo "Excepted: $0 number_of_variant"
    exit 1
fi

VARIANT=$1

URL="https://githubusercontent.com/Mr-Grag-Universe/MEPhI_LaPlas_lab_1.git/main/"
FILENAME="app_${VARIANT}"
CODE="main.c"
echo "Downloading file: $FILENAME"
curl -O "https://github.com/Mr-Grag-Universe/MEPhI_LaPlas_lab_1/raw/refs/heads/main/app_1"
if [ $? -ne 0 ]; then
    echo "Error: downloading error"
    exit 1
fi
echo "Downloaded"

echo "Downloading executable file"
curl -O "https://raw.githubusercontent.com/Mr-Grag-Universe/MEPhI_LaPlas_lab_1/refs/heads/main/main.c"
if [ $? -ne 0 ]; then
    echo "Error: downloading error"
exit 1
fi
echo "Downloaded"

echo "Copilling"
gcc -o main main.c -DSEED=$1

./main > out.txt 2>&1
if [ $? -ne 0 ]; then
    echo "Error: look at out.txt" >&2
    exit 1
fi

grep -oE '[0-9]+' out.txt | awk '$1 >= 100' > over100.txt

echo "Output:"
if [ -s over100.txt ]; then
    sort -n over100.txt
else
    echo "Empty"
fi

rm -f "$FILENAME" out.txt over100.txt main.c main

echo "End."
