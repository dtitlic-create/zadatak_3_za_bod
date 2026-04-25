#!/bin/bash

# prvi argument je putanja do direktorija
putanja=$1
# drugi argument je datotecni nastavak
ekstenzija=$2
# Skripta mora proći kroz sve datoteke u direktoriju i
# ispisati samo one datoteke koje imaju zadani nastavak. 
#Ako ne postoji nijedna datoteka s tim nastavkom,
# skripta mora ispisati poruku da nema takvih datoteka.

if [ $# != 2 ];then
	echo "Treba upisat tocno 2 argumenta"
fi
brojac=0
# prolaz kroz datoteke
for datoteka in "$putanja"/*"$ekstenzija";do
	if [ -f "$datoteka" ];then
		echo "$(basename "$datoteka")"
		((brojac++))
	fi
done
if [ $brojac == 0 ]; then
	echo "Nije pronadjena niti jedna datoteka s nastavkom $ekstenzija
	u direktoriju $putanja. "
fi
