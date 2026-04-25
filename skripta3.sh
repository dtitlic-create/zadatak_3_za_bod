#!/bin/bash
redni_broj=1
for datoteka in screenshots/*; do
	if [ -f $datoteka ];then
	ime=$(basename "$datoteka")
	novo_ime="screenshot_${redni_broj}_${ime}"
	mv "$datoteka" "screenshots/$novo_ime"
	((redni_broj++))
	fi
done
ls screenshots/*
