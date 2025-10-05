#!/bin/bash

START=$(date +%s%3N)
source outputs.sh

check_input $@
if [ $? -eq 1 ]; then
exit 1
else
path=$1
printf "Total number of folders (including all nested ones) = %d\n" $(folders $path)

printf "TOP 5 folders of maximum size arranged in descending order (path and size):\n"
top_folders $path

total_files $path
printf "Total number of files = %d\n" $?

printf "Number of:\n"
different_files $path

printf "TOP 10 files of maximum size arranged in descending order (path, size and type):\n"
top_files $path

printf "TOP 10 executable files of the maximum size arranged in descending order (path, size and MD5 hash of file):\n"
top_exec $path

END=$(date +%s%3N)
DIFF_MS=$(($END-$START))

DIFF_SEC=$(($DIFF_MS / 1000))
DIFF_REMAIN=$(($DIFF_MS % 1000))

printf "Script execution time (in seconds) = %d.%d\n" $DIFF_SEC $DIFF_REMAIN
fi
