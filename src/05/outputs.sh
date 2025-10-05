#!/bin/bash
source helpers.sh

function folders () {
local folders_number=$(sudo du -h $1 | sed '1d' | grep $1 | wc -l)
echo ${folders_number}
}

function top_folders () {
local path=$(realpath $1)
sudo du -h --max-depth=1 $path | sed '$d' | sort -hr | sed -n '1,5p' | awk '{
measure=substr($1,length($1),1)
str=substr($1,1,length($1)-1)
printf "%d - %s, %s %sB\n", NR, $2, str, measure}'
}

function total_files () {
local number=$(sudo ls -l $1 | grep "^-" | wc -l)
return $number
}

function different_files () {
local conf_files=$(sudo ls -l $1 | grep .conf | wc -l)
local text_files=$(sudo ls -l $1 | grep .txt | wc -l)
local exec_files=$(sudo find $1 -type f -executable | wc -l)
local log_files=$(sudo ls -l $1 | grep .log | wc -l)
local arc_files=$(sudo ls -l $1 | grep -e .zip -e .tar -e .tar.gz -e .tar.bz2 -e .tar.xz \
-e .rar -e .7z -e .gz -e .xz | wc -l)
local symlinks=$(sudo ls -l $1 | grep "^l" | wc -l)

local arr=($conf_files $text_files $exec_files $log_files $arc_files $symlinks)
output_different_files ${arr[@]}
}

function top_files () {
local path=$(realpath $1)
local cnt=1

sudo du -ah $path --max-depth=1 | sed '$d' | sort -hr | sed -n '1,10p' | while read -r size filepath;
do
	if [ -f "$filepath" ]; then
		local measure=$(make_measure $size)
		local str=$(make_str $size $measure)
		ext=$(get_extension "$filepath")
		if [ -n "$ext" ]; then
		printf "%d - %s, %s %s, %s\n" $cnt $filepath $str $measure $ext
		else
		printf "%d - %s, %s %s\n" $cnt $filepath $str $measure
		fi
		((cnt++))
	fi
done
}

function top_exec () {
local path=$(realpath $1)
local cnt=1

sudo find $path -type f -executable | sudo du -ah $path | grep "./[a-Z]" | \
sort -hr | sed -n '1,10p' | while read -r size filepath;
do
        local measure=$(make_measure $size)
        local str=$(make_str $size $measure)
	local sum=""
	if [ -f $filepath ]; then
        	sum=$(md5sum $filepath | awk '{print $1}')
        	printf "%d - %s, %s %s, %s\n" $cnt $filepath $str $measure $sum
        	((cnt++))
	fi
done
}
