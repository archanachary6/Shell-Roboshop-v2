#!/bin/bash

source ./common.sh
check_root 

cp mongo.repo /etc/yum.repos.d/mongo.repo
validate $? "Mongo repo file copied"

dnf install mongodb-org -y &>> $logs_file
validate $? "MongoDB installed"

systemctl enable mongod &>> $logs_file
validate $? "MongoDB service enabled" 

systemctl start mongod &>> $logs_file
validate $? "MongoDB service started"

sed -i 's/127.0.0.1/0.0.0.0/' /etc/mongod.conf
validate $? "MongoDB configuration updated"

systemctl restart mongod
validate $? "MongoDB service restarted"

total_time()
 



