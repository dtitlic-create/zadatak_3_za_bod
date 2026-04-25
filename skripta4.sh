#!/bin/bash

direktorij=$1
putanja_skripte=$0
if [ "$direktorij"=="$putanja_skripte" ];then
	echo "uneseni direktorij jednak je direktoriju skripte"
	for datoteka in "$direktorij"/*;do
		zip svi_zapisi.zip "$datoteka"
	done
	
elif [ $# -gt 1 ];then
	echo "uniso si vise od jednog argumenta"
else
	echo "uneseni direktorij nije jednak direktoriju skripte"
fi
