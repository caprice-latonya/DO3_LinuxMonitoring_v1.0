#!/bin/bash
source ./getters.sh
source ./helpers.sh

if [ $# -ne 0 ]; then
echo "There are no required parameters for the script"
else
output_data
echo -n "Do you want to write data in a file? [Y/N]: " ; read answer
if [[ $answer =~ ^[Yy]$ ]]
then
format="%d_%m_%y_%H_%M_%S.status"
filename=$(date +$format)
output_data > $filename
fi
fi

