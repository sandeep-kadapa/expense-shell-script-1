#!/bin/bash

source ./common.sh
check_root

# Setting up mysql root password

echo "Please enter root password" &>>$LOGFILE

read -p "Enter Password: " mysql_root_password

dnf install nodejs -y &>>$LOGFILE

if useradd expense || id "expense"
then
    echo "Expense user $G created $N"
else
    echo "Unable to create Expense user"
    exit 1
fi

mkdir -p /app &>>$LOGFILE

curl -o /tmp/backend.zip https://expense-builds.s3.us-east-1.amazonaws.com/expense-backend-v2.zip

cd /app

unzip /tmp/backend.zip &>>$LOGFILE

cd /app

npm install &>>$LOGFILE

cp /home/ec2-user/expense-shell-script-1/backend.service /etc/systemd/system/backend.service

systemctl daemon-reload &>>$LOGFILE

systemctl start backend &>>$LOGFILE

systemctl enable backend &>>$LOGFILE

dnf install mysql -y &>>$LOGFILE

echo "Enter mysql root Password" &>>$LOGFILE

mysql -h db.sandeepkadapa.online -uroot -p$mysql_root_Password < /app/schema/backend.sql

systemctl restart backend &>>$LOGFILE

echo "$G Backend setup completed $N"