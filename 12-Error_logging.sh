#! /bin/bash
DATE=$(date +%F)
logfile="/tmp/"$0"-$DATE.log"

userid=$(id -u)
if [ $userid -eq 197609 ]; then
#    apt-get install git -y >> logfile
    winget install git -y >> logfile
    if [ $? = 0 ]; then
        echo "git is installeed successfully"
    else
       echo "git is not installed"
    fi
else
    echo "you are not root user, run the script with root user"
    echo "git is not installed"
fi