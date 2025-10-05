#!/bin/bash
source ./helpers.sh

function def_color_back {
local code=""
case $1 in
5 ) code="\033[105m";;
6 ) code="\033[40m";;
2 ) code="\033[101m";;
3 ) code="\033[102m";;
4 ) code="\033[104m";;
1 ) code="\033[107m";;
esac
echo "$code"
}

function def_color_fore {
code=""
case $1 in
5) code='\033[95m';;
6 ) code='\033[30m';;
2 ) code='\033[91m';;
3 ) code='\033[92m';;
4 ) code='\033[94m';;
1 ) code='\033[97m';;
esac
echo "$code"
}

function color_output {
local back_names=$1
local fore_names=$2
local back_values=$3
local fore_values=$4

local bn=$(def_color_back $back_names)
local fn=$(def_color_fore $fore_names)
local bv=$(def_color_back $back_values)
local fv=$(def_color_fore $fore_values)
local reset_str="\033[0m"

output_data | awk -v bn=$bn -v fn=$fn -v bv=$bv -v fv=$fv -v reset_str=$reset_str '
BEGIN{ FS="=" } {
printf "%s%s%s%s=%s%s%s%s\n", bn, fn, $1, reset_str, bv, fv, $2, reset_str
}'
}

