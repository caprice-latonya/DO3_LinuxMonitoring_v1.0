#!/bin/bash
source ./helpers.sh

check_parameter $@
if [ $? -eq 0 ]
then
echo $1
fi
