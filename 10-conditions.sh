#! /bin/bash
path="/d/Devops/Devops/DevSecopsWithAWS-26S1/shell-script-files/1-helloworld1.sh"
# abosulte path  = full path - D:\Devops\Devops\DevSecopsWithAWS-26S1\shell-script-files\1-helloworld.sh
# relative path  = from your position what is your filepath - 1-helloworld.sh

if [ -e $path ]; then
    echo "$path exists" 
else 
    echo "$path doesnot found"
fi