#! /bin/bash
person1=$1
person2=$2
echo "$person1 : Hi $person2 , How are you ?"
echo "$person2 : Hi $person1 , I'm good . How about you ? "
echo "$person1 : Thanks for aksing . I'm good too."
echo "status of last command: $?"
echo "all arguments: $@"
echo "script name: $0"
echo "no of arguments: $#"

# DRY - Do not repeat yourself 
# arguments  
# syntax : person1=$1 , person2=$2
# Pass the value to the argument while running script : ./4-arguments.sh Elonmusk trumph 