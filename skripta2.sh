#!/bin/bash
# Prima 1 argument, broj od 1 do 10
broj=$1
if [ $broj -ge 1 ] && [ $broj -le 10 ]; then
	echo "Broj $broj je unutar zadanog raspona"
	echo "" > brojevi.txt
	for ((i=1; i<=$broj;i++)); do
		echo "$i" >> brojevi.txt
	done
else 
	echo "Argument mora biti broj od 1 do 10"
fi
