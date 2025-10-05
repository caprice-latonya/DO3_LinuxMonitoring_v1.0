#!/bin/bash

function check_input () {
local r=0
if [ $# -gt 1 ] || [ -z "$1" ]; then
echo "Must be only one directory path in input"
r=1
elif [ ${1: -1} != "/" ]; then
echo "Parameter must have '/' symbol at the end (only directories)"
r=1
elif [ ! -d "$1" ]; then
echo "No such directory"
r=1
fi
return $r
}

function output_different_files () {
printf "Configuration files (with the .conf extension) = %d\n" $1

printf "Text files = %d\n" $2

printf "Executable files = %d\n" $3

printf "Log files (with the extension .log) = %d\n" $4

printf "Archive files = %d\n" $5

printf "Symbolic links = %d\n" $6
}

function get_extension () {
echo $1 | awk '{ FS="/"
ext=split($NF, parts, ".")

if ( ext > 1 && length(parts[ext]) <= 5 && length(parts[ext]) > 0) {
print parts[ext]
} else {
print ""}
}'
}

function make_measure () {
local m=$(echo $1 | rev | cut -c 1 )
local measure=""
case $m in
	"K") measure="KB";;
	"M") measure="MB";;
	"G") measure="GB";;
	"P") measure="PB";;
	"T") measure="TB";;
	*) measure="B";;
esac
echo $measure
}

function make_str () {
local str=$1
if [ "$2" != "B" ]; then
str=$(echo $1 | sed 's/[KMGPT]//')
fi
echo $str
}
