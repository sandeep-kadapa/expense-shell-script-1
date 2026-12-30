#!/bin/bash

set -Eeuo pipefail

# Variables

USER=$(id -u)
TIMESTAMP=$(date +%F-%H-%M)
SCRIPTNAME=$(echo $0 | cut -d '.' -f1)
LOGFILE="/tmp/logs/$SCRIPTNAME-$TIMESTAMP-Server.log"
R=$(echo -e "\e[31m")
G=$(echo -e "\e[32m")
Y=$(echo -e "\e[33m")
N=$(echo -e "\e[0m")

mkdir -p /tmp/logs

# Functions

error_handling () {
    if [ $1 -ne 0 ]
    then
        echo "$2 is $R Failed $N"
        exit 1
    else
        echo "$2 is $G Succeed $N"
    fi
}

trap 'status=$? ; echo "error_handling $status $BASH_COMMAND failed at Line no $LINENO with status $status' ERR

#Checking Sudo access

check_root () {
if [ $USER -ne 0 ] &>>$LOGFILE
then
    echo "Please run this script with root access"
    exit 1
else
    echo "Script Running"
fi
}