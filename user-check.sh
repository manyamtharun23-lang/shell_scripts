#!/bin/bash

read -p "Enter username: " user

if id "$user" > /dev/null 2>&1; then
	echo "user $user exists."
else
	echo "user $user does not exist."
fi
