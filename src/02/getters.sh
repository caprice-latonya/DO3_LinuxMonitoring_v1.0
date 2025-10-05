#!/bin/bash

function get_time {
timedatectl | grep "Time zone" |
awk '{
sign = substr($5, 1, 1)
offset = substr($5, 1, 3) + 0
print "TIMEZONE = ", $3, "UTC", sign offset }'
}

function get_os {
awk '{
print "OS =", $1, $2, $3}
' /etc/issue |
sed '2d'
}

function get_date {
awk '
BEGIN{
FS=": "
format = "%d %b %G %T"
print "DATE =", strftime(format)
}'
}

function get_uptime {
uptime -p | awk 'BEGIN{
FS=","}
{print "UPTIME =", substr($1, 4)}'
}

function get_netmask {
ifconfig enp0s3 | grep netmask |
awk '{print "MASK =", $4, "(enp0s3)"}'
}

function get_gateway {
ip route | grep default |
awk '{print "GATEWAY =", $3}'
}

function get_meminfo {
free -b | grep -i mem |
awk '{
printf "RAM_TOTAL = %.3f GB\n", $2/1024/1024/1024
printf "RAM_USED = %.3f GB\n", $3/1024/1024/1024
printf "RAM_FREE = %.3f GB\n", $4/1024/1024/1024}'
}

function get_rootinfo {
df -k / | grep "/dev/" |
awk 'BEGIN{NR==2} {
printf "SPACE_ROOT = %.2f MB\n", $2/1024
printf "SPACE_ROOT_USED = %.2f MB\n", $3/1024
printf "SPACE_ROOT_FREE = %.2f MB\n", $4/1024}'
}
