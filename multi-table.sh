#!/bin/sh
COLUMN=$1
ROW=$2

if [ -z "$COLUMN" -o -z "$ROW" ]
then
    echo "Invalid input"
    exit 1
fi

if [ $COLUMN -le 0 -o $ROW -le 0 ]
then
    echo "Input must be greater than 0."
    exit 1
fi

r=1
while [ $r -le $ROW ] 
do
    c=1
    while [ $c -le $COLUMN ]
    do
	result=`expr $c \* $r`
	printf "%-8s" "$r*$c=$result "
	c=`expr $c + 1`
    done
    r=`expr $r + 1`
    echo
done


