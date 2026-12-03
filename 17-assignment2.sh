#! /bin/bash

# Shell script to automate the frontend for our expense tracker application :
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
    fi
}



if [ $(id -u) -ne 0 ]; then
    echo -e "${RED} Please run the script as root user ${NOCOLOR}"
    exit 1
fi


dnf install nginx -y >> $logfile
errorcheck $? "nginx Installation" >> $logfile

systemctl enable nginx
errorcheck $? "nginx enable" >> $logfile 

systemctl start nginx 
errorcheck $? "nginx start" >> $logfile 


if systemctl is-active --quiet nginx; then
    echo -e  "${GREEN} Nginx is running ${NOCOLOR}"
else
    echo -e "${RED} Nginx is NOT running ${NOCOLOR} "
    # Optional: Automatically restart Nginx
    # sudo systemctl start nginx
fi

echo "removing existing files from /usr/share/nginx/html" 
rm -rf /usr/share/nginx/html/*
errorcheck $? "nginx html cleanup" >> $logfile

echo "downloading frontend zip file from github"
curl -fL -o /tmp/frontend.zip https://github.com/DevSecopsWithAWS-26S1/ExpenseTracker/blob/main/expense-frontend-v2.zip?raw=true >> $logfile
errorcheck $? "frontend download" >> $logfile

echo "unzipping frontend zip file to /usr/share/nginx/html"
unzip /tmp/frontend.zip -d /usr/share/nginx/html/ >> $logfile

echo "nginx configuration for expense tracker application" 
cat << 'EOF' | sudo tee /etc/nginx/default.d/expense.conf > $logfile

location /api/ { proxy_pass http://localhost:8080/; }

location /health {
  stub_status on;
  access_log off;
}
EOF
errorcheck $? "nginx configuration" >> $logfile 

nginx -t
errorcheck $? "nginx configuration test" >> $logfile
systemctl reload nginx
errorcheck $? "nginx reload" >> $logfile 

echo "enabling httpd_can_network_connect boolean for nginx to connect to backend"
sudo setsebool -P httpd_can_network_connect 1 >> $logfile
errorcheck $? "setsebool httpd_can_network_connect" >> $logfile
