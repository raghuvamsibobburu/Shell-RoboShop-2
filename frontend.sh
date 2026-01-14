#!/bin/bash

source ./common.sh
check_root


dnf module disable nginx -y &>>LOG_FILE
VALIDATE $? "Disabling nodeJs"

dnf module enable nginx:1.24 -y &>>LOG_FILE
VALIDATE $? "Enabling nodeJs version:20"

dnf install nginx -y &>>LOG_FILE
VALIDATE $? "Installing nodeJs"

systemctl enable nginx &>>LOG_FILE
VALIDATE $? "Enabling nginx"

systemctl start nginx &>>LOG_FILE
VALIDATE $? "Started nginx"

rm -rf /usr/share/nginx/html/* &>>LOG_FILE
VALIDATE $? "Remove the default content that web server is serving."

curl -o /tmp/frontend.zip https://roboshop-artifacts.s3.amazonaws.com/frontend-v3.zip &>>LOG_FILE
VALIDATE $? "Download the frontend content"

cd /usr/share/nginx/html 
unzip /tmp/frontend.zip &>>LOG_FILE
VALIDATE $? "Unziped the frontend content."

rm -rf /etc/nginx/nginx.conf &>>LOG_FILE
VALIDATE $? "Created Nginx Reverse Proxy Configuration to reach backend services."

cp $SCRIPT_DIR/nginx.conf /etc/nginx/nginx.conf 
VALIDATE $? "Copying nginx.conf"

systemctl restart nginx &>>LOG_FILE
VALIDATE $? "Restarted nginx"

print_time


