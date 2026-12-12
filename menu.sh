#!/bin/bash

echo "===== MENU ====="
echo "1) show date"
echo "2) show disk usage"
echo "3) show mamory usage"
echo "4) Exit"
echo
read -p "Chooose an opstion (1-4): " choice

case $choice in
	1)
		date
		;;
	2)
		df -h /
		;;
	3)
		free -h
		;;
	4)
		echo "Goodbye!"
		;;
	
	*)
	        echo "Invali option. Choose 1 to 4."
	         ;;
esac
