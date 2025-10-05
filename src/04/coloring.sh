#!/bin/bash
source ./helpers.sh

default_colors=(1 2 3 4)
declare -A colors_dict=(
[1]="(white)"
[2]="(red)"
[3]="(green)"
[4]="(blue)"
[5]="(purple)"
[6]="(black)")

function read_colors () {
local arr=()
local default_outputs=(0 0 0 0)
while IFS="=" read -r key value; do
case $key in
"${keys[0]}")
	if [ -z $value ]
	then
	arr[0]=${default_colors[0]}
	default_outputs[0]=1
	else
	arr[0]=$value
	fi;;
"${keys[1]}")
	if [ -z $value ]
	then
	arr[1]=${default_colors[1]}
	default_outputs[1]=1
	else
	arr[1]=$value
	fi;;
"${keys[2]}")
	if [ -z $value ]
	then
	arr[2]=${default_colors[2]}
	default_outputs[2]=1
	else
	arr[2]=$value
	fi;;
"${keys[3]}")
	if [ -z $value ]
	then
	arr[3]=${default_colors[3]}
	default_outputs[3]=1
	else
	arr[3]=$value
	fi;;
esac
done < "$1"
echo ${arr[@]} ${default_outputs[@]}
}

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

function color_output () {
local colors=$(read_colors "$1")
local colors_arr=($colors)

local back_names=${colors_arr[0]}
local fore_names=${colors_arr[1]}
local back_values=${colors_arr[2]}
local fore_values=${colors_arr[3]}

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

function output_color_settings () {
local colors=$(read_colors "$1")
local colors_arr=($(echo ${colors[@]:0:7}))
local default_outputs=($(echo ${colors[@]:8}))

printf '\n'
if [ ${default_outputs[0]} -eq 1 ]
then
echo "Column 1 background = default" ${colors_dict[${colors_arr[0]}]}
else
echo "Column 1 background =" ${colors_arr[0]} ${colors_dict[${colors_arr[0]}]}
fi

if [ ${default_outputs[1]} -eq 1 ]
then
echo "Column 1 font color = default" ${colors_dict[${colors_arr[1]}]}
else
echo "Column 1 font color =" ${colors_arr[1]} ${colors_dict[${colors_arr[1]}]}
fi

if [ ${default_outputs[2]} -eq 1 ]
then
echo "Column 2 background = default" ${colors_dict[${colors_arr[2]}]}
else
echo "Column 2 background =" ${colors_arr[2]} ${colors_dict[${colors_arr[2]}]}
fi

if [ ${default_outputs[3]} -eq 1 ]
then
echo "Column 2 font color = default" ${colors_dict[${colors_arr[3]}]}
else
echo "Column 2 font color =" ${colors_arr[3]} ${colors_dict[${colors_arr[3]}]}
fi
}
