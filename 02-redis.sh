#!/bin/bash

source ./common.sh
check_root 


dnf module disable redis -y
dnf module enable redis:7 -y
dnf install redis -y
validate $? "Redis installed"

sed -i -e 's/^bind 127.0.0.1/bind 0.0.0.0/' -e 's/^protected-mode yes/protected-mode no/' /etc/redis/redis.conf
validate $? "Redis configuration updated"

systemctl enable redis
systemctl start redis
validate $? "Redis service started"
total_time()