#1/bin/bash

read -p "Enter a filename: " file

if [ -f "$file" ]; then
	echo "$file exists."
else
	echo "$file not found."
fi
