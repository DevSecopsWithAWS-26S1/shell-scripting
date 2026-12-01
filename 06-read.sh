#! /bin/bash 
echo "This script will add two numbers. Please provide the value below "
echo "Please enter Number1 value:"
read -s Number1
echo "Please enter Number2 value:"
read -s Number2
sum=$(($Number1 + $Number2))
echo "The sum of $Number1 &  $Number2 is : $sum"

# Hide user input : read -s 