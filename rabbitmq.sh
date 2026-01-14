#!/bin/bash

source ./common.sh
app_name=rabbitmq

check_root

echo "Please enter rabbitmq password to setup"
read -s RABBITMQ_PASSWD

cp rabbitmq.repo /etc/yum.repos.d/rabbitmqd.repo
VALIDATE $? "Copying rabbitmq repos"

dnf install rabbitmq-server -y &>>$LOG_FILE
VALIDATE $? "Installing Mongodb"

systemctl enable rabbitmq-server &>>$LOG_FILE
VALIDATE $? "Enabling rabbitmq-server"

systemctl start rabbitmq-server &>>$LOG_FILE
VALIDATE $? "Started rabbitmq-server"

rabbitmqctl add_user roboshop $RABBITMQ_PASSWD &>>$LOG_FILE
rabbitmqctl set_permissions -p / roboshop ".*" ".*" ".*" &>>$LOG_FILE

print_time