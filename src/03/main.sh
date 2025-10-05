#!/bin/bash
source ./getters.sh
source ./helpers.sh
source ./coloring.sh

input_parameters $@
if [ $? -eq 0 ]
then
color_output $1 $2 $3 $4
fi
