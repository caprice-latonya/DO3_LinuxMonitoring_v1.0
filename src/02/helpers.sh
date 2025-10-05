#!/bin/bash

function output_data {
echo "HOSTNAME = $HOSTNAME"
get_time
echo "USER = $USER"
get_os
get_date
get_uptime
awk '{print "UPTIME_SEC =", $1}' /proc/uptime
hostname -I | awk '{print "IP =", $1}'
get_netmask
get_gateway
get_meminfo
get_rootinfo
}
