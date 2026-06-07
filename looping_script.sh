#!/bin/bash


for FRUITS in apple banana mango; do
	echo "$FRUITS"
done



for (( i=0 ; i<5 ;i++ )); do
	echo "$i"
done



for FILE in /tmp/script/*.txt; do
	echo "Processing file"
	wc -l $FILE 
done
