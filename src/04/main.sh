#!/bin/bash
source ./getters.sh
source ./coloring.sh
source ./helpers.sh

file="colors.cfg"
check_input $#
if [ $? -ne 1 ]; then
check_color_config "$file"
if [ $? -eq 0 ]
then
color_output "$file"
output_color_settings "$file"
fi
fi
