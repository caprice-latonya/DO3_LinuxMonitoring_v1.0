#!/bin/bash

keys=("column1_background" "column1_font_color" "column2_background" "column2_font_color")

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

function check_input () {
local r=0
if [ $1 -ne 0 ]; then
echo "No required parameters needed"
r=1
fi
return $r
}

function check_color_config () {
local r=0
if ! [ -s "$1" ]
then
echo "No such file or file is empty"
r=1
else
local cnt=1
local values=()
while IFS="=" read -r key value; do
if [[ "$value" =~ [a-Z] ]] || [ "$key" != "${keys[((cnt-1))]}" ]; then
echo "Incorrect value in configuration file:" $1 "line" $cnt
r=1
break
fi
values+=("$value")
((cnt++))
done < "$1"

if [ $r -ne 1 ]; then
if [ "${values[0]}" == "${values[1]}" ] || [ "${values[2]}" == "${values[3]}" ]; then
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
