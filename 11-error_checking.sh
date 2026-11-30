#! /bin/bash
path="/d/Devops/Devops/DevSecopsWithAWS-26S1/shell-script-files/1-helloworld.sh"
# abosulte path  = full path - D:\Devops\Devops\DevSecopsWithAWS-26S1\shell-script-files\1-helloworld.sh
# relative path  = from your position what is your filepath - 1-helloworld.sh

if [ -e $path ]; then
    echo "$path exists" 
    if [ $? = 0 ]; then
        echo "The previous step is successfull"
    else 
        echo "The previous step is not sucessfull"
    fi
else 
    echo "$path doesnot found"
    if [ $? = 0 ]; then
        echo "The previous step is successfull"
    else 
        echo "The previous step is not sucessfull"
    fi
fi