#! /bin/bash
echo "This check whether a number greater than 100"
echo "Enter your number: "
read Number
if [ $Number -gt 100 ]; then
    echo "$Number is greater than 100"
else 
    echo "$Number is less than 100"
fi