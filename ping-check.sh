#!/bin/bash

read -p "Enter a website (Example: goole.com): " site
if ping -c 2 "$site" > /dev/null 2>&1; then
	echo "$site is reachable"
else
	echo "$site in not reachable"
fi
