#! /bin/bash
fruits=("apple" "banana" "mango")
echo "${fruits[0]}"
echo "${fruits[1]}"
# -1 :  last value in array 
echo "${fruits[-1]}"

# for i in "${!fruits[@]}"; do
#     echo "$i: ${fruits[$i]}"
# done

for fruitnames in $fruits
do 
    echo "${fruits[@]}"
done 
