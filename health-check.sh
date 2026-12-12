#!/bin/bash

echo "====== Server Health check ======"
echo "Date: $(date)"
echo

# 1. Disk check
disk=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$disk" -ge 90 ]; then
	echo "Dish: CRITICAL (${disk}% used)"
elif [ "$disk" -ge 75 ]; then
	echo "Disk: warning (${disk}% used)"
else
	echo "disk: ok (${disk}% used)"
fi

# 2. Memory check
mem=$(free | awk '/Mem:/ {printf "%d", $3/$2*100}')

if [ "$mem" -ge 90 ]; then
    echo "MEMORY: CRITICAL (${mem}% used)"
else
    echo "MEMORY: OK (${mem}% used)"
fi

# 3. Service check
if systemctl is-active --quiet sshd; then
    echo "SSHD: Running"
else
    echo "SSHD: NOT running"
fi
