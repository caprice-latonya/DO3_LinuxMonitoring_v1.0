#!/bin/bash

function input_parameters {
local r=0

if [ $# -ne 4 ]
then
echo "Four parameters must be entered" >&2
r=1
elif [ $# -eq 4 ]; then
for var in $@
do
if ! [[ $var =~ ^[1-6]$ ]]; then
echo "Parameters must be in range [1, 6]" >&2
r=1
break
fi
done

if [ $r -ne 1 ]; then
if [ $1 -eq $2 ] || [ $3 -eq $4 ]; then
printf '%s\n' "Parameters cannot be the same in positions (1, 2) and (3, 4) according to these rules:" >&2
printf '\t%s\n' \
"Parameter1 - background of values' names (HOSTNAME, TIMEZONE, USER etc)" \
"Parameter2 - color of values names' font (HOSTNAME, TIMEZONE, USER etc)" \
"Parameter3 - background of values (after '=' sign)" \
"Parameter4 - color of values' font (after '=' sign)" >&2
printf '%s\n' "Digits in range [1-6] are the colors of the proper parameter:" >&2
printf '\t%s     %s     %s     %s     %s     %s\n' \
"1 - white" "2 - red" "3 - green" "4 - blue" "5 - purple" "6 - black" >&2
printf '%s\n' "You can execute the script again and enter right parameters." >&2
r=1
fi
fi
fi

return $r
}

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
