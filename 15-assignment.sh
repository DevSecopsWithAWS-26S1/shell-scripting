#! /bin/bash

# 1. Shell script that should look for files odler than 10 days 
# 2. Delete the files 
# 3. script should have error check and logging mechanism(withtimestamp)

# Hint - use find 

date=$(date +%F)
# echo "The script name is $0"
# scriptname=$(basename $0)
# echo "$scriptname"
# finalefilename=$(echo "$scriptname" | cut -d. -f1)
# echo " $finalefilename " 
filename=$(basename $0 | cut -d. -f1)
# echo "The script name is $filename"
logfile="/tmp/"$filename"-$date.log" 
path=$1
days=$2

errorcheck(){
    if [ $1 -eq 0 ]; then
        echo "$2 days logs deleted successfully"
    else
        echo "deleting logs failed"
    fi
}

if [ -z "$path" ] || [ -z "$days" ]; then
    echo "Please provide the path and days as arguments"
    echo "Usage: $0 <path> <days>"
    exit 1
fi


if [ ! -d "$path" ]; then
    echo "The provided path does not exist or is not a directory"
    exit 1
fi

# searh for file older than 2 days and delete
find "$path" -type f -mtime "$days" -exec ls -lh {} + -exec rm -f {} + >> "$logfile"
errorcheck $? "$days"
