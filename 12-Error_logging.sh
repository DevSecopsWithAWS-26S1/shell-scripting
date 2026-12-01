#! /bin/bash
DATE=$(date +%F)
logfile="/tmp/"$0"-$DATE.log"

userid=$(id -u)
if [ $userid -eq 0 ]; then
    dnf install tree -y >> $logfile
    if [ $? = 0 ]; then
        echo "tree is installed successfully"
    else
       echo "tree is not installed"
    fi
else
    echo "you are not root user, run the script with root user"
    echo "tree is not installed"
fi