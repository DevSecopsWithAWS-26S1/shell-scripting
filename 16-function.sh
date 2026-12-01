#! /bin/bash
DATE=$(date +%F)
logfile="/tmp/"$0"-$DATE.log"

errorcheck(){
    if [ $1 -eq 0 ]; then
        echo "$2 software  installed"
    else
        echo "$2 software not installed"
    fi
}

userid=$(id -u)
if [ $userid -eq 0 ]; then
    dnf install tree -y >> $logfile
    errorcheck $? tree >> $logfile
else
    echo "you are not root user, run the script with root user"
    echo "git is not installed"
fi
