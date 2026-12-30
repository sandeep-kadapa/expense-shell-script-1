#!/bin/bash

source "./common.sh"
check_root

# Creating Logs directory

if mkdir -p /tmp/logs &>>$LOGFILE
then
    echo "Logs Directory created in tmp location"
else
    echo "Logs directory already existed in tmp location"
fi

# Setting up mysql root password

echo "Please enter root password" &>>$LOGFILE

read -p "Enter Password: " mysql_root_password

# Installing MySql server

dnf install mysql-server -y &>>$LOGFILE

# Enabling Mysql service

systemctl enable mysqld &>>$LOGFILE

# Starting Mysql service

systemctl start mysqld &>>$LOGFILE

# Changing default root password of mysql

mysql_secure_installation --set-root-pass $mysql_root_password &>>$LOGFILE

echo "$G Setting up DB Server Completed $N"