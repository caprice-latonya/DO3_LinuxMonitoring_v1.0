#!/bin/bash

function check_parameter {
local r=0
if [ $# -ne 1 ]
then
echo "One parameter must be entered" >&2
r=1
elif [[ $1 =~ ^[0-9]+.[0-9]+$ ]] || [[ $1 =~ ^[0-9]+$ ]]
then
echo "Parameter must be a string type" >&2
r=1
fi
return $r
}
