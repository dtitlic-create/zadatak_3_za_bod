#!/bin/bash

putanja=$1
if [ $# -ne 1 ];then
	echo "Nisi unio tocno jedan argument"
else
	if [ -d "$putanja" ] && [ -d "$putanja/.git" ]; then
		touch repozitorij_info.txt
		git add repozitorij_info.txt
		git commit -m "Koga briga za poruku"
		git log
	fi
fi
