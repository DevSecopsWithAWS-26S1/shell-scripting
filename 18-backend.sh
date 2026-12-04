#! /bin/bash

# Shell script to automate the backend for our expense tracker application :
# Spend some time on crontab syntax and how to schedule a job to run at a specific time and date.

DATE=$(date +%F)
filename=$(basename $0 | cut -d. -f1)
logfile="/tmp/"$filename"-$DATE.log"

RED='\e[31m'
GREEN='\e[32m'
NOCOLOR='\e[0m'

errorcheck(){
    if [ $1 -eq 0 ]; then
        echo -e "${GREEN} $2 successfull ${NOCOLOR}"
    else
        echo -e "${RED} $2 failed ${NOCOLOR}"
        exit 1 
    fi
}



if [ $(id -u) -ne 0 ]; then
    echo -e "${RED} Please run the script as root user ${NOCOLOR}"
    exit 1
fi


dnf module disable nodejs -y
errorcheck $? "nodejs module disable" >> $logfile

dnf module enable nodejs:20 -y
errorcheck $? "nodejs module enable" >> $logfile

dnf install nodejs -y >> $logfile
errorcheck $? "nodejs Installation" >> $logfile


dnf update -y openssh openssh-server openssh-clients
errorcheck $? "openssh update" >> $logfile 



useradd expense
errorcheck $? "expense user creation" >> $logfile 

mkdir /app
errorcheck $? "app directory creation" >> $logfile

echo "downloading backend zip file from github"
curl -fL -o /tmp/backend.zip https://github.com/DevSecopsWithAWS-26S1/ExpenseTracker/blob/main/expense-backend-v2.zip?raw=true
>> $logfile
errorcheck $? "backend download" >> $logfile

echo "unzipping backend zip file to /app"
unzip /tmp/backend.zip -d /app/ >> $logfile

cd /app
npm install
errorcheck $? "npm install" >> $logfile


echo "Backend service configuration for expense tracker application" 
cat << 'EOF' | sudo tee /etc/systemd/system/backend.service > $logfile

[Unit]
Description=Expense Backend Service

[Service]
User=expense
Environment=DB_HOST="<MYSQL-SERVER-IPADDRESS>"
Environment=DB_PWD="ExpenseApp@1"
ExecStart=/bin/node /app/index.js
SyslogIdentifier=backend

[Install]
WantedBy=multi-user.target

EOF

errorcheck $? "backend service configuration" >> $logfile 

systemctl daemon-reload
systemctl enable backend
systemctl start backend

if systemctl is-active --quiet backend; then
    echo -e  "${GREEN} Backend is running ${NOCOLOR}"
else
    echo -e "${RED} Backend is NOT running ${NOCOLOR} "
    # Optional: Automatically restart the backend
    # sudo systemctl start backend
fi

